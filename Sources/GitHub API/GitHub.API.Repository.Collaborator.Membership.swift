public import Coder
public import Either
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Repository.Collaborator {
    @frozen public struct Membership: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Collaborator.Membership: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Either<GitHub.API.Failure, Bool>

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Either<GitHub.API.Failure, Bool> {
        switch input.status.code {
        case 204:
            input.content = nil
            return .right(true)

        case 404:
            input.content = nil
            return .right(false)

        default:
            return .left(try GitHub.API.Failure.Refusal().parse(&input))
        }
    }

    public func serialize(_ output: Either<GitHub.API.Failure, Bool>, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        switch output {
        case .left(let failure):
            try GitHub.API.Failure.Refusal().serialize(failure, into: &buffer)

        case .right(let member):
            buffer.status = member ? .noContent : .notFound
            buffer.content = nil
        }
    }
}

extension GitHub.API.Repository.Collaborator.Membership: Swift.Hashable {}
