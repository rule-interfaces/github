public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var blocks: GitHubContracts10.User.Blocks { get }
            var codespaces: GitHubContracts10.User.Codespaces { get }
            var docker: GitHubContracts10.User.Docker { get }
            var email: GitHubContracts10.User.Email { get }
            var emails: GitHubContracts10.User.Emails { get }
            var followers: GitHubContracts10.User.Followers { get }
            var following: GitHubContracts10.User.Following { get }
            var gpgKeys: GitHubContracts10.User.GpgKeys { get }
            var installations: GitHubContracts10.User.Installations { get }
            var interactionLimits: GitHubContracts10.User.InteractionLimits { get }
            var issueFields: GitHubContracts10.User.IssueFields { get }
            var issueTypes: GitHubContracts10.User.IssueTypes { get }
            var issues: GitHubContracts10.User.Issues { get }
            var keys: GitHubContracts10.User.Keys { get }
            var marketplacePurchases: GitHubContracts10.User.MarketplacePurchases { get }
            var memberships: GitHubContracts10.User.Memberships { get }
            var migrations: GitHubContracts10.User.Migrations { get }
            var orgs: GitHubContracts10.User.Orgs { get }
            var packages: GitHubContracts10.User.Packages { get }
            var publicEmails: GitHubContracts10.User.PublicEmails { get }
            var repos: GitHubContracts10.User.Repos { get }
            var repositoryInvitations: GitHubContracts10.User.RepositoryInvitations { get }
            var socialAccounts: GitHubContracts10.User.SocialAccounts { get }
            var sshSigningKeys: GitHubContracts10.User.SshSigningKeys { get }
            var starred: GitHubContracts10.User.Starred { get }
            var subscriptions: GitHubContracts10.User.Subscriptions { get }
            var teams: GitHubContracts10.User.Teams { get }
            var projectsV2: GitHubContracts10.User.ProjectsV2 { get }
            func get() async throws(GitHub.Failure) -> GitHubContracts10.User.Reply.Get
            func update(_ request: GitHubContracts10.User.Request.Update) async throws(GitHub.Failure) -> GitHub.PrivateUser
            func get(accountId: Int64) async throws(GitHub.Failure) -> GitHubContracts10.User.Reply.GetAccountId
        }
    }
}

extension GitHubContracts10.User: HTTP.Interface {}

extension GitHubContracts10.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user"
    }
}

extension GitHubContracts10.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "user"
        HTTP.Body.json(GitHubContracts10.User.Request.Update.self)
    }
}

extension GitHubContracts10.User.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "user/blocks",
            "user/codespaces",
            "user/emails",
            "user/followers",
            "user/following",
            "user/gpg_keys",
            "user/installations",
            "user/interaction-limits",
            "user/issue-fields",
            "user/issue-types",
            "user/issues",
            "user/keys",
            "user/marketplace_purchases",
            "user/migrations",
            "user/orgs",
            "user/packages",
            "user/public_emails",
            "user/repos",
            "user/repository_invitations",
            "user/social_accounts",
            "user/ssh_signing_keys",
            "user/starred",
            "user/subscriptions",
            "user/teams"
        )
        "user"
        \.accountId
    }
}

extension GitHubContracts10.User {
    public enum Request {}
}

extension GitHubContracts10.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var email: Swift.String?
        public var blog: Swift.String?
        public var twitterUsername: Swift.String?
        public var company: Swift.String?
        public var location: Swift.String?
        public var hireable: Bool?
        public var bio: Swift.String?

        public init(
            name: Swift.String? = nil,
            email: Swift.String? = nil,
            blog: Swift.String? = nil,
            twitterUsername: Swift.String? = nil,
            company: Swift.String? = nil,
            location: Swift.String? = nil,
            hireable: Bool? = nil,
            bio: Swift.String? = nil
        ) {
            self.name = name
            self.email = email
            self.blog = blog
            self.twitterUsername = twitterUsername
            self.company = company
            self.location = location
            self.hireable = hireable
            self.bio = bio
        }
    }
}

extension GitHubContracts10.User {
    public enum Reply {}
}

extension GitHubContracts10.User.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case privateUser(GitHub.PrivateUser)
        indirect case publicUser(GitHub.PublicUser)
        case other(JSON)
    }
}

extension GitHubContracts10.User.Reply {
    public enum GetAccountId: Hashable, Sendable, JSON.Coded {
        indirect case privateUser(GitHub.PrivateUser)
        indirect case publicUser(GitHub.PublicUser)
        case other(JSON)
    }
}

extension GitHubContracts10.User.Reply.Get {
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

extension GitHubContracts10.User.Reply.GetAccountId {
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
