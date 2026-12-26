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

extension GitHubContracts9.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func list(
                teamId: Int64,
                _ query: GitHubContracts9.Teams.Repos.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Teams.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]>
            func get(teamId: Int64, owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamRepository?>
            func replace(teamId: Int64, owner: Swift.String, repo: Swift.String, _ request: GitHubContracts9.Teams.Repos.Request.Replace) async throws(GitHub.Failure)
            func delete(teamId: Int64, owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Teams.Repos: HTTP.Interface {}

extension GitHubContracts9.Teams.Repos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "repos"
        HTTP.Query.form(GitHubContracts9.Teams.Repos.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Teams.Repos.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.MinimalRepository].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Teams.Repos.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.MinimalRepository].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Teams.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "repos"
        \.owner
        \.repo
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<GitHub.TeamRepository.Codec>>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(GitHub.TeamRepository.coder))), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Teams.Repos.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "teams"
        \.teamId
        "repos"
        \.owner
        \.repo
        HTTP.Body.json(GitHubContracts9.Teams.Repos.Request.Replace.self)
    }
}

extension GitHubContracts9.Teams.Repos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "teams"
        \.teamId
        "repos"
        \.owner
        \.repo
    }
}

extension GitHubContracts9.Teams.Repos {
    public enum Request {}
}

extension GitHubContracts9.Teams.Repos.Request {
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

extension GitHubContracts9.Teams.Repos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var permission: GitHubContracts9.Teams.Repos.Request.Replace.Permission?

        public init(permission: GitHubContracts9.Teams.Repos.Request.Replace.Permission? = nil) {
            self.permission = permission
        }
    }
}

extension GitHubContracts9.Teams.Repos {
    public enum Reply {}
}

extension GitHubContracts9.Teams.Repos.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Teams.Repos.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Teams.Repos.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Teams.Repos.Request.Replace.Permission {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "moderate": .moderate
            case "push": .push
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .pull: "pull"
        case .moderate: "moderate"
        case .push: "push"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Teams.Repos.Request.Replace {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case moderate
        case push
        case admin
        case other(Swift.String)
    }
}
