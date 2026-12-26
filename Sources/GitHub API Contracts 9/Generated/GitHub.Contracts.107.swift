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

extension GitHubContracts9.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                teamId: Int64,
                _ query: GitHubContracts9.Teams.Members.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Teams.Members.Reply.ListHeaders, [GitHub.TeamMember]>
            func get(teamId: Int64, username: Swift.String) async throws(GitHub.Failure)
            func replace(teamId: Int64, username: Swift.String) async throws(GitHub.Failure)
            func delete(teamId: Int64, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Teams.Members: HTTP.Interface {}

extension GitHubContracts9.Teams.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "members"
        HTTP.Query.form(GitHubContracts9.Teams.Members.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts9.Teams.Members.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.TeamMember].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts9.Teams.Members.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.TeamMember].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts9.Teams.Members.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "teams"
        \.teamId
        "members"
        \.username
    }
}

extension GitHubContracts9.Teams.Members.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "teams"
        \.teamId
        "members"
        \.username
    }
}

extension GitHubContracts9.Teams.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "teams"
        \.teamId
        "members"
        \.username
    }
}

extension GitHubContracts9.Teams.Members {
    public enum Request {}
}

extension GitHubContracts9.Teams.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var role: GitHubContracts9.Teams.Members.Request.ListQuery.Role?
        public var perPage: Int64?
        public var page: Int64?

        public init(role: GitHubContracts9.Teams.Members.Request.ListQuery.Role? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.role = role
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts9.Teams.Members {
    public enum Reply {}
}

extension GitHubContracts9.Teams.Members.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts9.Teams.Members.Request.ListQuery.Role {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts9.Teams.Members.Request.ListQuery {
    public enum Role: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case member
        case maintainer
        case all
    }
}

extension GitHubContracts9.Teams.Members.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts9.Teams.Members.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
