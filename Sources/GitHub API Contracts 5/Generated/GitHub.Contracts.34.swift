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

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collaborators: Collaborators.Interface, Sendable {
        public protocol Interface {
            var permission: GitHubContracts5.Repos.Collaborators.Permission { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Collaborators.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Collaborators.Reply.ListHeaders, [GitHub.Collaborator]>
            func get(owner: Swift.String, repo: Swift.String, username: Swift.String) async throws(GitHub.Failure)
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                username: Swift.String,
                _ request: GitHubContracts5.Repos.Collaborators.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.RepositoryInvitation?>
            func delete(owner: Swift.String, repo: Swift.String, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Collaborators: HTTP.Interface {}

extension GitHubContracts5.Repos.Collaborators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "collaborators"
        HTTP.Query.form(GitHubContracts5.Repos.Collaborators.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Collaborators.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Collaborator].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Collaborators.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Collaborator].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Collaborators.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "collaborators"
        \.username
    }
}

extension GitHubContracts5.Repos.Collaborators.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "collaborators"
        \.username
        HTTP.Body.json(GitHubContracts5.Repos.Collaborators.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.RepositoryInvitation.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.RepositoryInvitation.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Collaborators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "collaborators"
        \.username
    }
}

extension GitHubContracts5.Repos.Collaborators {
    public enum Request {}
}

extension GitHubContracts5.Repos.Collaborators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var affiliation: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Affiliation?
        public var permission: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Permission?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            affiliation: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Affiliation? = nil,
            permission: GitHubContracts5.Repos.Collaborators.Request.ListQuery.Permission? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.affiliation = affiliation
            self.permission = permission
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Collaborators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var permission: Swift.String?

        public init(permission: Swift.String? = nil) {
            self.permission = permission
        }
    }
}

extension GitHubContracts5.Repos.Collaborators {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Collaborators.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Collaborators.Request.ListQuery.Affiliation {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Collaborators.Request.ListQuery.Permission {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts5.Repos.Collaborators.Request.ListQuery {
    public enum Affiliation: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case outside
        case direct
        case all
    }
}

extension GitHubContracts5.Repos.Collaborators.Request.ListQuery {
    public enum Permission: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pull
        case triage
        case moderate
        case push
        case maintain
        case admin
    }
}

extension GitHubContracts5.Repos.Collaborators.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Collaborators.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
