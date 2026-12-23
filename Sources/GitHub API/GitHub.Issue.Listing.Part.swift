public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.Issue.Listing {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.Issue.Listing.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.Issue.Listing

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.Issue.Listing> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.Repository.Slug.Part()
            "issues"
            HTTP.Query.Field<GitHub.Issue.State>("state")
            HTTP.Query.Field<GitHub.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.Issue.Listing(
                    repository: parts.first.first.first,
                    state: parts.first.first.second,
                    page: parts.second,
                    size: parts.first.second
                )
            },
            from: { listing in
                Pair(Pair(Pair(listing.repository, listing.state), listing.size), listing.page)
            }
        )
    }
}

extension GitHub.Issue.Listing.Part: Swift.Hashable {}
