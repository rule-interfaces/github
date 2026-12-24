public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Commit.Range {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Commit.Range.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Commit.Range

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Commit.Range> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "compare"
            GitHub.API.Routing.range
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Commit.Range(
                    repository: parts.first.first.first,
                    base: .init(parts.first.first.second.first),
                    head: .init(parts.first.first.second.second),
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { range in
                Pair(Pair(Pair(range.repository, Pair(range.base.underlying, range.head.underlying)), range.size), range.page)
            }
        )
    }
}

extension GitHub.API.Commit.Range: GitHub.API.Paged {
    public static var member: String? { "commits" }

    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, base: base, head: head, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Commit.Range.Part: Swift.Hashable {}
