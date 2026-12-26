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

extension GitHubContracts4.Repos.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var publicKey: GitHubContracts4.Repos.Agents.Secrets.PublicKey { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts4.Repos.Agents.Secrets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Agents.Secrets.Reply.ListHeaders, GitHubContracts4.Repos.Agents.Secrets.Reply.List>
            func get(owner: Swift.String, repo: Swift.String, secretName: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsSecret
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                secretName: Swift.String,
                _ request: GitHubContracts4.Repos.Agents.Secrets.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(owner: Swift.String, repo: Swift.String, secretName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Agents.Secrets: HTTP.Interface {}

extension GitHubContracts4.Repos.Agents.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "agents/secrets"
        HTTP.Query.form(GitHubContracts4.Repos.Agents.Secrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Agents.Secrets.Reply.ListHeaders>, HTTP.Reply.JSON<GitHubContracts4.Repos.Agents.Secrets.Reply.List.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Agents.Secrets.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts4.Repos.Agents.Secrets.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts4.Repos.Agents.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/agents/secrets/public-key")
        "repos"
        \.owner
        \.repo
        "agents/secrets"
        \.secretName
    }
}

extension GitHubContracts4.Repos.Agents.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "agents/secrets"
        \.secretName
        HTTP.Body.json(GitHubContracts4.Repos.Agents.Secrets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Agents.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "agents/secrets"
        \.secretName
    }
}

extension GitHubContracts4.Repos.Agents.Secrets {
    public enum Request {}
}

extension GitHubContracts4.Repos.Agents.Secrets.Request {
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

extension GitHubContracts4.Repos.Agents.Secrets.Request {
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

extension GitHubContracts4.Repos.Agents.Secrets {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Agents.Secrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts4.Repos.Agents.Secrets.Reply {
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

extension GitHubContracts4.Repos.Agents.Secrets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Agents.Secrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
