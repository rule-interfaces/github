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

extension GitHubContracts10.User.Memberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orgs: Orgs.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GitHubContracts10.User.Memberships.Orgs.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders, [GitHub.OrgMembership]>
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OrgMembership
            func update(
                org: Swift.String,
                _ request: GitHubContracts10.User.Memberships.Orgs.Request.Update
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.OrgMembership>
        }
    }
}

extension GitHubContracts10.User.Memberships.Orgs: HTTP.Interface {}

extension GitHubContracts10.User.Memberships.Orgs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/memberships/orgs"
        HTTP.Query.form(GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrgMembership].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrgMembership].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/memberships/orgs"
        \.org
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "user/memberships/orgs"
        \.org
        HTTP.Body.json(GitHubContracts10.User.Memberships.Orgs.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.OrgMembership.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.OrgMembership.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Memberships.Orgs {
    public enum Request {}
}

extension GitHubContracts10.User.Memberships.Orgs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var state: GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.State?
        public var perPage: Int64?
        public var page: Int64?

        public init(state: GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.State? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.state = state
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let state: GitHubContracts10.User.Memberships.Orgs.Request.Update.State

        public init() {
            self.state = .active
        }

        private init(state: GitHubContracts10.User.Memberships.Orgs.Request.Update.State) {
            self.state = state
        }
    }
}

extension GitHubContracts10.User.Memberships.Orgs {
    public enum Reply {}
}

extension GitHubContracts10.User.Memberships.Orgs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Memberships.Orgs.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case pending
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Memberships.Orgs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Memberships.Orgs.Request.Update.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Memberships.Orgs.Request.Update {
    public enum State: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}
