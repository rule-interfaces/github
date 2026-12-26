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

extension GitHubContracts10.User.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var publicKey: GitHubContracts10.User.Codespaces.Secrets.PublicKey { get }
            var repositories: GitHubContracts10.User.Codespaces.Secrets.Repositories { get }
            func list(
                _ query: GitHubContracts10.User.Codespaces.Secrets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders, GitHubContracts10.User.Codespaces.Secrets.Reply.List>
            func get(secretName: Swift.String) async throws(GitHub.Failure) -> GitHub.CodespacesSecret
            func replace(
                secretName: Swift.String,
                _ request: GitHubContracts10.User.Codespaces.Secrets.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(secretName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets: HTTP.Interface {}

extension GitHubContracts10.User.Codespaces.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/codespaces/secrets"
        HTTP.Query.form(GitHubContracts10.User.Codespaces.Secrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts10.User.Codespaces.Secrets.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts10.User.Codespaces.Secrets.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user/codespaces/secrets/public-key")
        "user/codespaces/secrets"
        \.secretName
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/codespaces/secrets"
        \.secretName
        HTTP.Body.json(GitHubContracts10.User.Codespaces.Secrets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/codespaces/secrets"
        \.secretName
    }
}

extension GitHubContracts10.User.Codespaces.Secrets {
    public enum Request {}
}

extension GitHubContracts10.User.Codespaces.Secrets.Request {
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

extension GitHubContracts10.User.Codespaces.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var keyId: Swift.String
        public var encryptedValue: Swift.String?
        public var selectedRepositoryIds: [GitHubContracts10.User.Codespaces.Secrets.Request.Replace.SelectedRepositoryIds]?

        public init(keyId: Swift.String, encryptedValue: Swift.String? = nil, selectedRepositoryIds: [GitHubContracts10.User.Codespaces.Secrets.Request.Replace.SelectedRepositoryIds]? = nil) {
            self.keyId = keyId
            self.encryptedValue = encryptedValue
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets {
    public enum Reply {}
}

extension GitHubContracts10.User.Codespaces.Secrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var secrets: [GitHub.CodespacesSecret]

        public init(totalCount: Int64, secrets: [GitHub.CodespacesSecret]) {
            self.totalCount = totalCount
            self.secrets = secrets
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts10.User.Codespaces.Secrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Request.Replace.SelectedRepositoryIds {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Request.Replace {
    public enum SelectedRepositoryIds: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(Swift.String)
        case other(JSON)
    }
}
