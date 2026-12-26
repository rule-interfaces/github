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

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autolinks: Autolinks.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.Autolink]
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts4.Repos.Autolinks.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders, GitHub.Autolink>
            func get(owner: Swift.String, repo: Swift.String, autolinkId: Int64) async throws(GitHub.Failure) -> GitHub.Autolink
            func delete(owner: Swift.String, repo: Swift.String, autolinkId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Autolinks: HTTP.Interface {}

extension GitHubContracts4.Repos.Autolinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "autolinks"
    }
}

extension GitHubContracts4.Repos.Autolinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "autolinks"
        HTTP.Body.json(GitHubContracts4.Repos.Autolinks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Autolink.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Autolink.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts4.Repos.Autolinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "autolinks"
        \.autolinkId
    }
}

extension GitHubContracts4.Repos.Autolinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "autolinks"
        \.autolinkId
    }
}

extension GitHubContracts4.Repos.Autolinks {
    public enum Request {}
}

extension GitHubContracts4.Repos.Autolinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keyPrefix: Swift.String
        public var urlTemplate: Swift.String
        public var isAlphanumeric: Bool?

        public init(keyPrefix: Swift.String, urlTemplate: Swift.String, isAlphanumeric: Bool? = nil) {
            self.keyPrefix = keyPrefix
            self.urlTemplate = urlTemplate
            self.isAlphanumeric = isAlphanumeric
        }
    }
}

extension GitHubContracts4.Repos.Autolinks {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Autolinks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts4.Repos.Autolinks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
