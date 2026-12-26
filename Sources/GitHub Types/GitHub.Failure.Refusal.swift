import Byte
public import Coder
public import GitHub
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension GitHub.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension GitHub.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = GitHub.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> GitHub.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var error: GitHub.BasicError?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                error = try GitHub.BasicError.coder.parse(content.span)
            } catch {}
        }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: GitHub.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try GitHub.BasicError.coder.serialize(error, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension GitHub.Failure.Refusal: Swift.Hashable {}
