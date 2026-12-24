public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Issue.Comments {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Issue.Comments.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Issue.Comments

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Issue.Comments> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "issues"
            HTTP.Segment.Value<Int>()
            "comments"
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
            GitHub.API.Routing.time("since")
        }
        .map(
            to: { parts in
                GitHub.API.Issue.Comments(
                    repository: parts.first.first.first.first,
                    number: .init(parts.first.first.first.second),
                    since: parts.second,
                    page: parts.first.second,
                    size: parts.first.first.second
                )
            },
            from: { comments in
                Pair(Pair(Pair(Pair(comments.repository, comments.number.underlying), comments.size), comments.page), comments.since)
            }
        )
    }
}

extension GitHub.API.Issue.Comments: GitHub.API.Paged {
    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, number: self.number, since: since, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Issue.Comments.Part: Swift.Hashable {}
