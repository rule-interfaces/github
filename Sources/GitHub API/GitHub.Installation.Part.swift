public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.Installation {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.Installation.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.Installation.ID

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.Installation.ID> {
        HTTP.Segment.Value<UInt64>().map(to: { GitHub.Installation.ID($0) }, from: { $0.underlying })
    }
}

extension GitHub.Installation.Part: Swift.Hashable {}
