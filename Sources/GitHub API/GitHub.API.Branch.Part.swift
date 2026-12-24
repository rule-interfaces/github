public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Branch {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Branch.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Branch.Name

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Branch.Name> {
        GitHub.API.Routing.names.map(to: { GitHub.API.Branch.Name($0) }, from: { $0.underlying })
    }
}

extension GitHub.API.Branch.Part: Swift.Hashable {}
