public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Repository.Slug {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Slug.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Repository.Slug

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Repository.Slug> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Routing.name { GitHub.API.Routing.safe($0, dots: false) }
            GitHub.API.Routing.name { GitHub.API.Routing.safe($0, dots: true) }
        }
        .map(
            to: { parts in GitHub.API.Repository.Slug(owner: .init(parts.first), name: .init(parts.second)) },
            from: { slug in Pair(slug.owner.underlying, slug.name.underlying) }
        )
    }
}

extension GitHub.API.Repository.Slug.Part: Swift.Hashable {}
