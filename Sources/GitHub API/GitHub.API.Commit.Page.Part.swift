public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Commit.Page {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Commit.Page.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Commit.Page

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Commit.Page> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "commits"
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
            GitHub.API.Routing.time("since")
        }
        .map(
            to: { parts in
                GitHub.API.Commit.Page(
                    repository: parts.first.first.first,
                    since: parts.second,
                    page: parts.first.second,
                    size: parts.first.first.second
                )
            },
            from: { commits in
                Pair(Pair(Pair(commits.repository, commits.size), commits.page), commits.since)
            }
        )
    }
}

extension GitHub.API.Commit.Page: GitHub.API.Paged {
    public func page(_ number: GitHub.API.Page.Number, size: GitHub.API.Page.Size?) -> Self {
        Self(repository: repository, since: since, page: number, size: size ?? self.size)
    }
}

extension GitHub.API.Commit.Page.Part: Swift.Hashable {}
