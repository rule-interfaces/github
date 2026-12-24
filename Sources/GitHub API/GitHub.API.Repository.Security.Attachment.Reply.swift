import Byte
public import Coder
public import Either
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension GitHub.API.Repository.Security.Attachment {
    @frozen public struct Reply: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Security.Attachment.Reply: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Either<GitHub.API.Failure, GitHub.API.Repository.Security.Attachment?>

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(
        _ input: inout HTTP.Router.Response
    ) throws(HTTP.Router.Error) -> Either<GitHub.API.Failure, GitHub.API.Repository.Security.Attachment?> {
        switch input.status.code {
        case 200:
            defer { input.content = nil }
            guard let content = input.content else { throw .malformed }
            do throws(JSON.Error) {
                return .right(try GitHub.API.Repository.Security.Attachment.coder.parse(content.span))
            } catch {
                throw .malformed
            }

        case 204:
            input.content = nil
            return .right(nil)

        default:
            return .left(try GitHub.API.Failure.Refusal().parse(&input))
        }
    }

    public func serialize(
        _ output: Either<GitHub.API.Failure, GitHub.API.Repository.Security.Attachment?>,
        into buffer: inout HTTP.Router.Response
    ) throws(HTTP.Router.Error) {
        switch output {
        case .left(let failure):
            try GitHub.API.Failure.Refusal().serialize(failure, into: &buffer)

        case .right(let attachment?):
            buffer.status = .ok
            try GitHub.API.Reading.write(attachment, with: GitHub.API.Repository.Security.Attachment.coder, into: &buffer)

        case .right(nil):
            buffer.status = .noContent
            buffer.content = nil
        }
    }
}

extension GitHub.API.Repository.Security.Attachment.Reply: Swift.Hashable {}
