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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var codespaces: GitHubContracts2.Orgs.Members.Codespaces { get }
            var copilot: GitHubContracts2.Orgs.Members.Copilot { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Members.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Members.Reply.ListHeaders, [GitHub.SimpleUser]>
            func get(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
            func delete(org: Swift.String, username: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Members: HTTP.Interface {}

extension GitHubContracts2.Orgs.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "members"
        HTTP.Query.form(GitHubContracts2.Orgs.Members.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Members.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SimpleUser].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Members.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SimpleUser].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Members.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "members"
        \.username
    }
}

extension GitHubContracts2.Orgs.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "members"
        \.username
    }
}

extension GitHubContracts2.Orgs.Members {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: GitHubContracts2.Orgs.Members.Request.ListQuery.Filter?
        public var role: GitHubContracts2.Orgs.Members.Request.ListQuery.Role?
        public var perPage: Int64?
        public var page: Int64?

        public init(
            filter: GitHubContracts2.Orgs.Members.Request.ListQuery.Filter? = nil,
            role: GitHubContracts2.Orgs.Members.Request.ListQuery.Role? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil
        ) {
            self.filter = filter
            self.role = role
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts2.Orgs.Members {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Members.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Members.Request.ListQuery.Filter {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Members.Request.ListQuery.Role {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts2.Orgs.Members.Request.ListQuery {
    public enum Filter: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _2FaDisabled = "2fa_disabled"
        case _2FaInsecure = "2fa_insecure"
        case all
    }
}

extension GitHubContracts2.Orgs.Members.Request.ListQuery {
    public enum Role: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case admin
        case member
    }
}

extension GitHubContracts2.Orgs.Members.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Members.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
