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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrations: Migrations.Interface, Sendable {
        public protocol Interface {
            var archive: GitHubContracts10.User.Migrations.Archive { get }
            var repos: GitHubContracts10.User.Migrations.Repos { get }
            var repositories: GitHubContracts10.User.Migrations.Repositories { get }
            func list(
                _ query: GitHubContracts10.User.Migrations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Migrations.Reply.ListHeaders, [GitHub.Migration]>
            func create(_ request: GitHubContracts10.User.Migrations.Request.Create) async throws(GitHub.Failure) -> GitHub.Migration
            func get(migrationId: Int64, _ query: GitHubContracts10.User.Migrations.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.Migration
        }
    }
}

extension GitHubContracts10.User.Migrations: HTTP.Interface {}

extension GitHubContracts10.User.Migrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/migrations"
        HTTP.Query.form(GitHubContracts10.User.Migrations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Migrations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Migration].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Migrations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Migration].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Migrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/migrations"
        HTTP.Body.json(GitHubContracts10.User.Migrations.Request.Create.self)
    }
}

extension GitHubContracts10.User.Migrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/migrations"
        \.migrationId
        HTTP.Query.form(GitHubContracts10.User.Migrations.Request.GetQuery.self)
    }
}

extension GitHubContracts10.User.Migrations {
    public enum Request {}
}

extension GitHubContracts10.User.Migrations.Request {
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

extension GitHubContracts10.User.Migrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var repositories: [Swift.String]
        public var lockRepositories: Bool?
        public var excludeMetadata: Bool?
        public var excludeGitData: Bool?
        public var excludeAttachments: Bool?
        public var excludeReleases: Bool?
        public var excludeOwnerProjects: Bool?
        public var orgMetadataOnly: Bool?
        public var exclude: [Swift.String]?

        public init(
            repositories: [Swift.String],
            lockRepositories: Bool? = nil,
            excludeMetadata: Bool? = nil,
            excludeGitData: Bool? = nil,
            excludeAttachments: Bool? = nil,
            excludeReleases: Bool? = nil,
            excludeOwnerProjects: Bool? = nil,
            orgMetadataOnly: Bool? = nil,
            exclude: [Swift.String]? = nil
        ) {
            self.repositories = repositories
            self.lockRepositories = lockRepositories
            self.excludeMetadata = excludeMetadata
            self.excludeGitData = excludeGitData
            self.excludeAttachments = excludeAttachments
            self.excludeReleases = excludeReleases
            self.excludeOwnerProjects = excludeOwnerProjects
            self.orgMetadataOnly = orgMetadataOnly
            self.exclude = exclude
        }
    }
}

extension GitHubContracts10.User.Migrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var exclude: [Swift.String]?

        public init(exclude: [Swift.String]? = nil) {
            self.exclude = exclude
        }
    }
}

extension GitHubContracts10.User.Migrations {
    public enum Reply {}
}

extension GitHubContracts10.User.Migrations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Migrations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Migrations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
