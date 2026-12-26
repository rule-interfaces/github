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
public import JSON_Macros

extension GitHubContracts3.Orgs.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                teamSlug: Swift.String,
                _ query: GitHubContracts3.Orgs.Teams.Repos.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Teams.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]>
            func get(org: Swift.String, teamSlug: Swift.String, owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamRepository?>
            func replace(org: Swift.String, teamSlug: Swift.String, owner: Swift.String, repo: Swift.String, _ request: GitHubContracts3.Orgs.Teams.Repos.Request.Replace) async throws(GitHub.Failure)
            func delete(org: Swift.String, teamSlug: Swift.String, owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Repos: HTTP.Interface {}

extension GitHubContracts3.Orgs.Teams.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "repos"
        HTTP.Query.form(GitHubContracts3.Orgs.Teams.Repos.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.Teams.Repos.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.Teams.Repos.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Teams.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "repos"
        \.owner
        \.repo
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.TeamRepository.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.TeamRepository.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts3.Orgs.Teams.Repos.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "repos"
        \.owner
        \.repo
        HTTP.Body.json(GitHubContracts3.Orgs.Teams.Repos.Request.Replace.self)
    }
}

extension GitHubContracts3.Orgs.Teams.Repos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "teams"
        \.teamSlug
        "repos"
        \.owner
        \.repo
    }
}

extension GitHubContracts3.Orgs.Teams.Repos {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Teams.Repos.Request {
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

extension GitHubContracts3.Orgs.Teams.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var permission: Swift.String?

        public init(permission: Swift.String? = nil) {
            self.permission = permission
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Repos {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Teams.Repos.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Repos.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.Teams.Repos.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
