import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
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

extension GitHubContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var projectsV2: GitHubContracts10.Users.ProjectsV2 { get }
            var attestations: GitHubContracts10.Users.Attestations { get }
            var copilotSpaces: GitHubContracts10.Users.CopilotSpaces { get }
            var docker: GitHubContracts10.Users.Docker { get }
            var events: GitHubContracts10.Users.Events { get }
            var followers: GitHubContracts10.Users.Followers { get }
            var following: GitHubContracts10.Users.Following { get }
            var gists: GitHubContracts10.Users.Gists { get }
            var gpgKeys: GitHubContracts10.Users.GpgKeys { get }
            var hovercard: GitHubContracts10.Users.Hovercard { get }
            var installation: GitHubContracts10.Users.Installation { get }
            var keys: GitHubContracts10.Users.Keys { get }
            var orgs: GitHubContracts10.Users.Orgs { get }
            var packages: GitHubContracts10.Users.Packages { get }
            var receivedEvents: GitHubContracts10.Users.ReceivedEvents { get }
            var repos: GitHubContracts10.Users.Repos { get }
            var settings: GitHubContracts10.Users.Settings { get }
            var socialAccounts: GitHubContracts10.Users.SocialAccounts { get }
            var sshSigningKeys: GitHubContracts10.Users.SshSigningKeys { get }
            var starred: GitHubContracts10.Users.Starred { get }
            var subscriptions: GitHubContracts10.Users.Subscriptions { get }
            func list(_ query: GitHubContracts10.Users.Request.ListQuery) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Reply.ListHeaders, [GitHub.SimpleUser]>
            func get(username: Swift.String) async throws(GitHub.Failure) -> GitHubContracts10.Users.Reply.Get
        }
    }
}

extension GitHubContracts10.Users: HTTP.Interface {}

extension GitHubContracts10.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        HTTP.Query.form(GitHubContracts10.Users.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.Users.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.SimpleUser].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.Users.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.SimpleUser].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
    }
}

extension GitHubContracts10.Users {
    public enum Request {}
}

extension GitHubContracts10.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: Int64?
        public var perPage: Int64?

        public init(since: Int64? = nil, perPage: Int64? = nil) {
            self.since = since
            self.perPage = perPage
        }
    }
}

extension GitHubContracts10.Users {
    public enum Reply {}
}

extension GitHubContracts10.Users.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case privateUser(GitHub.PrivateUser)
        indirect case publicUser(GitHub.PublicUser)
        case other(JSON)
    }
}

extension GitHubContracts10.Users.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.Users.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.Users.Reply.Get {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["user_view_type"] == .string("private") { return .privateUser(try GitHub.PrivateUser.coder.parse(json: json)) }
                if json.isObject && json["user_view_type"] == .string("public") { return .publicUser(try GitHub.PublicUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .privateUser(let value): try GitHub.PrivateUser.coder.json(value)
                case .publicUser(let value): try GitHub.PublicUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
