public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.User.Account {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.User.Account.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.User.ID

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.User.ID> {
        HTTP.Segment.Value<UInt64>().map(to: { GitHub.API.User.ID($0) }, from: { $0.underlying })
    }
}

extension GitHub.API.User.Account.Part: Swift.Hashable {}
