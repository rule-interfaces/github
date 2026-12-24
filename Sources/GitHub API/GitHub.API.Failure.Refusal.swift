import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension GitHub.API.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension GitHub.API.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = GitHub.API.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> GitHub.API.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let message: GitHub.API.Message?
        do throws(JSON.Error) {
            message = try input.content.map { content throws(JSON.Error) in try GitHub.API.Message.coder.parse(content.span) }
        } catch {
            message = nil
        }
        input.content = nil
        return .refused(message, input.status)
    }

    public func serialize(_ output: GitHub.API.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let message, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let message else {
            buffer.content = nil
            return
        }
        try GitHub.API.Reading.write(message, with: GitHub.API.Message.coder, into: &buffer)
    }
}

extension GitHub.API.Failure.Refusal: Swift.Hashable {}
