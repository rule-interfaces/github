public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.User {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.User.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.User.Login

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.User.Login> {
        GitHub.API.Routing.name { GitHub.API.Routing.safe($0, dots: false) }
            .map(to: { GitHub.API.User.Login($0) }, from: { $0.underlying })
    }
}

extension GitHub.API.User.Part: Swift.Hashable {}
