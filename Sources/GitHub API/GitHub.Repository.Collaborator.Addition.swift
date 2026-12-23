public import Coder
public import Either
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.Repository.Collaborator {
    @frozen public struct Addition: Sendable {
        public init() {}
    }
}

extension GitHub.Repository.Collaborator.Addition: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Either<GitHub.Failure, GitHub.Repository.Collaborator.Invitation>

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(
        _ input: inout HTTP.Router.Response
    ) throws(HTTP.Router.Error) -> Either<GitHub.Failure, GitHub.Repository.Collaborator.Invitation> {
        switch input.status.code {
        case 201:
            input.content = nil
            return .right(.invited)

        case 204:
            input.content = nil
            return .right(.existing)

        default:
            return .left(try GitHub.Failure.Refusal().parse(&input))
        }
    }

    public func serialize(
        _ output: Either<GitHub.Failure, GitHub.Repository.Collaborator.Invitation>,
        into buffer: inout HTTP.Router.Response
    ) throws(HTTP.Router.Error) {
        switch output {
        case .left(let failure):
            try GitHub.Failure.Refusal().serialize(failure, into: &buffer)

        case .right(let invitation):
            buffer.status = invitation == .invited ? .created : .noContent
            buffer.content = nil
        }
    }
}

extension GitHub.Repository.Collaborator.Addition: Swift.Hashable {}
