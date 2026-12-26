import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Invitations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Invitations.Reply.ListHeaders, [GitHub.RepositoryInvitation]>
            func update(
                owner: Swift.String,
                repo: Swift.String,
                invitationId: Int64,
                _ request: GitHubContracts6.Repos.Invitations.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.RepositoryInvitation
            func delete(owner: Swift.String, repo: Swift.String, invitationId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Invitations: HTTP.Interface {}

extension GitHubContracts6.Repos.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "invitations"
        HTTP.Query.form(GitHubContracts6.Repos.Invitations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Invitations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.RepositoryInvitation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Invitations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.RepositoryInvitation].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Invitations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "invitations"
        \.invitationId
        HTTP.Body.json(GitHubContracts6.Repos.Invitations.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Invitations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "invitations"
        \.invitationId
    }
}

extension GitHubContracts6.Repos.Invitations {
    public enum Request {}
}

extension GitHubContracts6.Repos.Invitations.Request {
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

extension GitHubContracts6.Repos.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var permissions: GitHubContracts6.Repos.Invitations.Request.Update.Permissions?

        public init(permissions: GitHubContracts6.Repos.Invitations.Request.Update.Permissions? = nil) {
            self.permissions = permissions
        }
    }
}

extension GitHubContracts6.Repos.Invitations {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Invitations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Invitations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Invitations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Invitations.Request.Update.Permissions {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "maintain": .maintain
            case "triage": .triage
            case "moderate": .moderate
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .maintain: "maintain"
        case .triage: "triage"
        case .moderate: "moderate"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHubContracts6.Repos.Invitations.Request.Update {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case maintain
        case triage
        case moderate
        case admin
        case other(Swift.String)
    }
}
