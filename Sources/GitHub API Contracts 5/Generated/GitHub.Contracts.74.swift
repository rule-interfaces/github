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

extension GitHubContracts5.Repos.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var publicKey: GitHubContracts5.Repos.Environments.Secrets.PublicKey { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ query: GitHubContracts5.Repos.Environments.Secrets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Environments.Secrets.Reply.ListHeaders, GitHubContracts5.Repos.Environments.Secrets.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, secretName: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsSecret
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                secretName: Swift.String,
                _ request: GitHubContracts5.Repos.Environments.Secrets.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, secretName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Environments.Secrets: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "secrets"
        HTTP.Query.form(GitHubContracts5.Repos.Environments.Secrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.Environments.Secrets.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts5.Repos.Environments.Secrets.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.Environments.Secrets.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts5.Repos.Environments.Secrets.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/environments/{}/secrets/public-key")
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "secrets"
        \.secretName
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "secrets"
        \.secretName
        HTTP.Body.json(GitHubContracts5.Repos.Environments.Secrets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "secrets"
        \.secretName
    }
}

extension GitHubContracts5.Repos.Environments.Secrets {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.Secrets.Request {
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

extension GitHubContracts5.Repos.Environments.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var encryptedValue: Swift.String
        public var keyId: Swift.String

        public init(encryptedValue: Swift.String, keyId: Swift.String) {
            self.encryptedValue = encryptedValue
            self.keyId = keyId
        }
    }
}

extension GitHubContracts5.Repos.Environments.Secrets {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.Secrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var secrets: [GitHub.ActionsSecret]

        public init(totalCount: Int64, secrets: [GitHub.ActionsSecret]) {
            self.totalCount = totalCount
            self.secrets = secrets
        }
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.Environments.Secrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
