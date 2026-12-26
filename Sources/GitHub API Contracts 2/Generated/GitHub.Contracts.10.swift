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

extension GitHubContracts2.Orgs.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var publicKey: GitHubContracts2.Orgs.Codespaces.Secrets.PublicKey { get }
            var repositories: GitHubContracts2.Orgs.Codespaces.Secrets.Repositories { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Codespaces.Secrets.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders, GitHubContracts2.Orgs.Codespaces.Secrets.Reply.List>
            func get(
                org: Swift.String,
                secretName: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders, GitHub.CodespacesOrgSecret>
            func replace(
                org: Swift.String,
                secretName: Swift.String,
                _ request: GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(org: Swift.String, secretName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets: HTTP.Interface {}

extension GitHubContracts2.Orgs.Codespaces.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "codespaces/secrets"
        HTTP.Query.form(GitHubContracts2.Orgs.Codespaces.Secrets.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts2.Orgs.Codespaces.Secrets.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts2.Orgs.Codespaces.Secrets.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/codespaces/secrets/public-key")
        "orgs"
        \.org
        "codespaces/secrets"
        \.secretName
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.CodespacesOrgSecret.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.CodespacesOrgSecret.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "codespaces/secrets"
        \.secretName
        HTTP.Body.json(GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "codespaces/secrets"
        \.secretName
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Request {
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

extension GitHubContracts2.Orgs.Codespaces.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var visibility: GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.Visibility
        public var encryptedValue: Swift.String?
        public var keyId: Swift.String?
        public var selectedRepositoryIds: [Int64]?

        public init(
            visibility: GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.Visibility,
            encryptedValue: Swift.String? = nil,
            keyId: Swift.String? = nil,
            selectedRepositoryIds: [Int64]? = nil
        ) {
            self.visibility = visibility
            self.encryptedValue = encryptedValue
            self.keyId = keyId
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var secrets: [GitHub.CodespacesOrgSecret]

        public init(totalCount: Int64, secrets: [GitHub.CodespacesOrgSecret]) {
            self.totalCount = totalCount
            self.secrets = secrets
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces.Secrets.Request.Replace {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}
