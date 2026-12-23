public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.User {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.User.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.User.Login

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.User.Login> {
        GitHub.Routing.name { GitHub.Routing.safe($0, dots: false) }
            .map(to: { GitHub.User.Login($0) }, from: { $0.underlying })
    }
}

extension GitHub.User.Part: Swift.Hashable {}
