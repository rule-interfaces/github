public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Workflow.Identifier {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Workflow.Identifier.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Workflow.Identifier

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Workflow.Identifier> {
        GitHub.API.Routing.name { GitHub.API.Routing.safe($0, dots: true) }.map(
            to: { text throws(HTTP.Router.Error) -> GitHub.API.Workflow.Identifier in
                guard let identifier = GitHub.API.Workflow.Identifier(text) else { throw .mismatch }
                return identifier
            },
            from: { identifier in identifier.description }
        )
    }
}

extension GitHub.API.Workflow.Identifier.Part: Swift.Hashable {}
