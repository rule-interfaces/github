#if CLI
    internal import Byte
    internal import File_System
    public import GitHub_API
    public import HTTP
    public import HTTP_Router
    public import HTTP_Router_Interface
    public import IETF_RFC_9110
    internal import Process
    #if os(Windows)
        internal import Either
        internal import Thread
    #endif

    extension GitHub.API.CLI: HTTP.Transport {
        public typealias Chunks = HTTP.Sending<Never>.Whole

        public func send(_ request: HTTP.Router.Request) async throws(Error) -> HTTP.Router.Response {
            guard var target = request.target.reference else {
                throw .malformed("gh api takes a path, not \(request.target)")
            }
            if target.first == "/" { target.removeFirst() }
            guard request.headers[.authorization].isEmpty else {
                throw .malformed("gh authenticates itself: an Authorization header would stand on its command line")
            }
            var arguments = command + ["api", "-i", "--method", "\(request.method)"]
            for field in request.headers {
                arguments += ["-H", "\(field.name): \(field.value.text)"]
            }
            var staged: File.Path? = nil
            if let content = request.content, !content.isEmpty {
                let path = try Self.stage(content)
                staged = path
                arguments += ["--input", path.description]
            }
            arguments.append(target)
            defer {
                if let staged {
                    do throws(File.System.Delete.Error) {
                        try File.System.Delete.delete(at: staged)
                    } catch {}
                }
            }
            let output: Process.Output
            let configuration = Process.Spawn.Configuration(
                executable: "/usr/bin/env",
                arguments: arguments,
                stdout: .pipe,
                stderr: .pipe
            )
            #if os(Windows)
                do throws(Either<Thread.Pool.Error, Process.Error>) {
                    output = try await Thread.Pool.shared.run { () throws(Process.Error) in
                        try Process.Spawn.run(configuration)
                    }
                } catch {
                    throw .spawn("cannot run gh: \(error)")
                }
            #else
                do throws(Process.Error) {
                    output = try await Process.Spawn.output(of: configuration)
                } catch {
                    throw .spawn("cannot run gh: \(error)")
                }
            #endif
            guard case .exited(let code) = output.status else {
                throw .exit("gh did not exit normally: \(output.status)")
            }
            guard let stdout = output.stdout, !stdout.isEmpty else {
                var message = ""
                if let stderr = output.stderr { message = Swift.String(decoding: stderr, as: Swift.UTF8.self) }
                throw .exit(
                    "gh api \("\(request.method)") \(target) exited \(code) and wrote no response"
                        + (message.isEmpty ? "" : ": \(message)")
                )
            }
            return try Self.response(stdout)
        }

        public func stream(_ request: HTTP.Router.Request) async throws(Error) -> HTTP.Message.Response<Chunks> {
            let response = try await send(request)
            return .init(
                status: response.status,
                reason: response.reason,
                headers: response.headers,
                content: .init(response.content),
                trailers: response.trailers
            )
        }
    }

    extension GitHub.API.CLI {
        private static func stage(_ body: [Byte]) throws(Error) -> File.Path {
            let anchor: File.Path
            do throws(File.Path.Error) {
                anchor = try File.Path.Temporary.deterministic(prefix: "github-cli-body", key: "", suffix: "")
            } catch {
                throw .body("cannot resolve a temporary directory: \(error)")
            }
            let path: File.Path
            do throws(File.Path.Temporary.Error) {
                path = try File.Path.Temporary.sibling(of: anchor, prefix: "github-cli-body-", suffix: ".json")
            } catch {
                throw .body("cannot mint a temporary body path: \(error)")
            }
            do throws(File.System.Write.Atomic.Error) {
                try File(path).write.atomic(contentsOf: body)
            } catch {
                throw .body("cannot stage the request body: \(error)")
            }
            return path
        }

        public static func response(_ bytes: [UInt8]) throws(Error) -> HTTP.Router.Response {
            var start = bytes.startIndex
            var code: Swift.Int? = nil
            var headers = HTTP.Message.Headers()
            var body: [Byte] = []
            while start < bytes.endIndex {
                let end = bytes[start...].firstIndex(of: 0x0A)
                var line = bytes[start..<(end ?? bytes.endIndex)]
                if line.last == 0x0D { line = line.dropLast() }
                start = end.map { $0 + 1 } ?? bytes.endIndex
                if code == nil {
                    guard !line.isEmpty else { break }
                    code = try status(line)
                    continue
                }
                if line.isEmpty, end != nil {
                    body = bytes[start...].map { Byte($0) }
                    break
                }
                headers.append(try field(line))
            }
            guard let code else { throw .malformed("gh wrote no status line") }
            return .init(status: .init(code), headers: headers, content: body)
        }

        private static func status(_ line: ArraySlice<UInt8>) throws(Error) -> Swift.Int {
            let text = Swift.String(decoding: line, as: Swift.UTF8.self)
            var rest = Swift.Substring(text)
            while rest.first == " " { rest = rest.dropFirst() }
            while let first = rest.first, first != " " { rest = rest.dropFirst() }
            while rest.first == " " { rest = rest.dropFirst() }
            let code = rest.prefix { $0 != " " }
            guard let code = Swift.Int(code) else { throw .malformed("cannot read a status code from \(text)") }
            return code
        }

        private static func field(_ line: ArraySlice<UInt8>) throws(Error) -> HTTP.Field {
            guard let separator = line.firstIndex(of: 0x3A) else {
                throw .malformed("cannot read a header field from \(Swift.String(decoding: line, as: Swift.UTF8.self))")
            }
            var value = line[(separator + 1)...]
            while value.first == 0x20 || value.first == 0x09 { value = value.dropFirst() }
            do throws(HTTP.Field.Error) {
                return try .init(
                    name: Swift.String(decoding: line[..<separator], as: Swift.UTF8.self),
                    value: Swift.String(decoding: value, as: Swift.UTF8.self)
                )
            } catch {
                throw .malformed("cannot read a header field from \(Swift.String(decoding: line, as: Swift.UTF8.self)): \(error)")
            }
        }
    }
#endif
