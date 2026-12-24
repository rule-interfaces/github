public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Branch.Compare {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Branch.Compare.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Branch.Compare

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Branch.Compare> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "compare"
            GitHub.API.Routing.range
            HTTP.Query.Field<Int>.Optional("per_page").map(to: { _ in () }, from: { 1 })
        }
        .map(
            to: { parts in
                GitHub.API.Branch.Compare(repository: parts.first, base: .init(parts.second.first), head: .init(parts.second.second))
            },
            from: { compare in Pair(compare.repository, Pair(compare.base.underlying, compare.head.underlying)) }
        )
    }
}

extension GitHub.API.Branch.Compare.Part: Swift.Hashable {}
