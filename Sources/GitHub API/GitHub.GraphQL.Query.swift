public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_JSON
public import IETF_RFC_9110
import JSON

extension GitHub.GraphQL {
    @frozen public struct Query<Request: GitHub.GraphQL.Queried>: Sendable {
        public init() {}
    }
}

extension GitHub.GraphQL.Query: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = Request

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> Request {
        guard let content = input.content else { throw .mismatch }
        let json: JSON
        do throws(JSON.Error) {
            json = try JSON.parse(content)
        } catch {
            throw .mismatch
        }
        guard json["query"].isString, String(json["query"]) == Request.query else { throw .mismatch }
        return try HTTP.Body.json(Request.self).parse(&input)
    }

    public func serialize(_ output: Request, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        try HTTP.Body.json(Request.self).serialize(output, into: &buffer)
    }
}
