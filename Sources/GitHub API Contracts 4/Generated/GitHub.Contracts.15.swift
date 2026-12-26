import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationSecrets: OrganizationSecrets.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Actions.OrganizationSecrets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.ListHeaders, GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.List>
        }
    }
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/organization-secrets"
        HTTP.Query.form(GitHubContracts4.Repos.Actions.OrganizationSecrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.ListHeaders.self),
                HTTP.Reply.JSON(GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.List.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.Request {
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

extension GitHubContracts4.Repos.Actions.OrganizationSecrets {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var secrets: [GitHub.ActionsSecret]

        public init(totalCount: Int64, secrets: [GitHub.ActionsSecret]) {
            self.totalCount = totalCount
            self.secrets = secrets
        }
    }
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Actions.OrganizationSecrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
