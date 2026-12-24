public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Installation {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Installation.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Installation.ID

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Installation.ID> {
        HTTP.Segment.Value<UInt64>().map(to: { GitHub.API.Installation.ID($0) }, from: { $0.underlying })
    }
}

extension GitHub.API.Installation.Part: Swift.Hashable {}
