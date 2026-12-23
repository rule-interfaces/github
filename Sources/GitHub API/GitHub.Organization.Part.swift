public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.Organization {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.Organization.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.Organization.Name

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.Organization.Name> {
        GitHub.Routing.name().map(to: { GitHub.Organization.Name($0) }, from: { $0.underlying })
    }
}

extension GitHub.Organization.Part: Swift.Hashable {}
