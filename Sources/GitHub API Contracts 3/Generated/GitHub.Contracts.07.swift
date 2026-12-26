import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                patRequestId: Int64,
                _ query: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders, [GitHub.MinimalRepository]>
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories: HTTP.Interface {}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "personal-access-token-requests"
        \.patRequestId
        "repositories"
        HTTP.Query.form(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders>,
                HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories {
    public enum Request {}
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
