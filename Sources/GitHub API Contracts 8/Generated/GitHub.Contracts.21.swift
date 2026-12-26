public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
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
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHubContracts8.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            var suspended: GitHubContracts8.App.Installations.Suspended { get }
            func list(
                _ query: GitHubContracts8.App.Installations.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.App.Installations.Reply.ListHeaders, [GitHub.Installation]>
            func get(installationId: Int64) async throws(GitHub.Failure) -> GitHub.Installation
            func delete(installationId: Int64) async throws(GitHub.Failure)
            func accessTokens(
                installationId: Int64,
                _ query: GitHubContracts8.App.Installations.Request.AccessTokensQuery,
                _ request: GitHubContracts8.App.Installations.Request.AccessTokens
            ) async throws(GitHub.Failure) -> GitHub.InstallationToken
        }
    }
}

extension GitHubContracts8.App.Installations: HTTP.Interface {}

extension GitHubContracts8.App.Installations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/installations"
        HTTP.Query.form(GitHubContracts8.App.Installations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.App.Installations.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Installation].Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts8.App.Installations.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Installation].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts8.App.Installations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/installations"
        \.installationId
    }
}

extension GitHubContracts8.App.Installations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "app/installations"
        \.installationId
    }
}

extension GitHubContracts8.App.Installations.AccessTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "app/installations"
        \.installationId
        "access_tokens"
        HTTP.Query.form(GitHubContracts8.App.Installations.Request.AccessTokensQuery.self)
        HTTP.Body.json(GitHubContracts8.App.Installations.Request.AccessTokens.self)
    }
}

extension GitHubContracts8.App.Installations {
    public enum Request {}
}

extension GitHubContracts8.App.Installations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var outdated: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, outdated: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.since = since
            self.outdated = outdated
        }
    }
}

extension GitHubContracts8.App.Installations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AccessTokensQuery: Hashable, Sendable, Form.Coded {
        public var clientId: Swift.String?

        public init(clientId: Swift.String? = nil) {
            self.clientId = clientId
        }
    }
}

extension GitHubContracts8.App.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTokens: Hashable, Sendable, JSON.Coded {
        public var repositories: [Swift.String]?
        public var repositoryIds: [Int64]?
        public var permissions: GitHub.AppPermissions?

        public init(repositories: [Swift.String]? = nil, repositoryIds: [Int64]? = nil, permissions: GitHub.AppPermissions? = nil) {
            self.repositories = repositories
            self.repositoryIds = repositoryIds
            self.permissions = permissions
        }
    }
}

extension GitHubContracts8.App.Installations {
    public enum Reply {}
}

extension GitHubContracts8.App.Installations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts8.App.Installations.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.App.Installations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
