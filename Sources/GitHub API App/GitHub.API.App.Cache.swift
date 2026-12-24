#if App
    internal import File_System
    internal import GitHub_API
    internal import JSON

    extension GitHub.API.App {

        struct Cache: Sendable {
            let directory: File.Directory
            let identity: Swift.String
        }
    }

    extension GitHub.API.App.Cache {

        func file(
            owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission]
        ) -> File {
            let name = "token.\(identity).\(Self.key(owner: owner, permissions: permissions)).json"
            do throws(Path::Path.Component.Error) {
                return directory[file: try File.Path.Component(name)]
            } catch {
                return directory[file: File.Path.Component(unchecked: "token.invalid.json")]
            }
        }

        static func key(
            owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission]
        ) -> Swift.String {
            let narrowing = permissions.sorted().map { "\($0.name)-\($0.level)" }
                .joined(separator: ".")
            return narrowing.isEmpty ? "\(owner.underlying).all" : "\(owner.underlying).\(narrowing)"
        }
    }

    extension GitHub.API.App.Cache {

        func prepare() throws(GitHub.API.App.Error) {
            do throws(File.System.Create.Directory.Error) {
                try directory.create.recursive()
            } catch {
                throw .cache("cannot create the token cache directory: \(error)")
            }
            do throws(File.System.Metadata.Permissions.Error) {
                try File.System.Metadata.Permissions.set(
                    [.owner.read, .owner.write, .owner.execute],
                    at: directory.path
                )
            } catch {
                throw .cache("cannot restrict the token cache directory: \(error)")
            }
        }

        func read(
            owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission],
            at now: Swift.Int64
        ) -> GitHub.API.App.Token? {
            let file = file(owner: owner, permissions: permissions)
            guard file.stat.exists else { return nil }
            let contents: Swift.String
            do throws(GitHub.API.App.Error) {
                contents = try GitHub.API.App.read(file)
            } catch {
                return nil
            }
            do throws(JSON.Error) {
                let token = try GitHub.API.App.Token.coder.parse(contents)
                return token.isUsable(at: now) ? token : nil
            } catch {
                return nil
            }
        }

        func write(
            _ token: GitHub.API.App.Token,
            owner: GitHub.API.Owner.Login,
            permissions: [GitHub.API.Installation.Permission]
        ) throws(GitHub.API.App.Error) {
            try prepare()
            let file = file(owner: owner, permissions: permissions)
            var bytes: [Swift.UInt8] = []
            do throws(JSON.Error) {
                try GitHub.API.App.Token.coder.serialize(token, into: &bytes)
            } catch {
                throw .cache("cannot write the token cache entry")
            }
            do throws(File.System.Write.Atomic.Error) {
                try file.write.atomic(Swift.String(decoding: bytes, as: Swift.UTF8.self))
            } catch {
                throw .cache("cannot write the token cache entry: \(error)")
            }
            do throws(File.System.Metadata.Permissions.Error) {
                try File.System.Metadata.Permissions.set([.owner.read, .owner.write], at: file.path)
            } catch {
                throw .cache("cannot restrict the token cache entry: \(error)")
            }
        }
    }
#endif
