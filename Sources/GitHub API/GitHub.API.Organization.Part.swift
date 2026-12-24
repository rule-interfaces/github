public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Organization {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Organization.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Organization.Name

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Organization.Name> {
        GitHub.API.Routing.name().map(to: { GitHub.API.Organization.Name($0) }, from: { $0.underlying })
    }
}

extension GitHub.API.Organization.Part: Swift.Hashable {}
