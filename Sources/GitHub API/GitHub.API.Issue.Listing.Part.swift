public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension GitHub.API.Issue.Listing {
    @frozen public struct Part: Sendable {
        public init() {}
    }
}

extension GitHub.API.Issue.Listing.Part: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = GitHub.API.Issue.Listing

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<GitHub.API.Issue.Listing> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            GitHub.API.Repository.Slug.Part()
            "issues"
            HTTP.Query.Field<GitHub.API.Issue.State>("state")
            HTTP.Query.Field<GitHub.API.Page.Size>("per_page")
            HTTP.Query.Field<GitHub.API.Page.Number>("page")
        }
        .map(
            to: { parts in
                GitHub.API.Issue.Listing(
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

extension GitHub.API.Issue.Listing.Part: Swift.Hashable {}
