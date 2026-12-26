public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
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
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hooks: Hooks.Interface, Sendable {
        public protocol Interface {
            var config: GitHubContracts6.Repos.Hooks.Config { get }
            var deliveries: GitHubContracts6.Repos.Hooks.Deliveries { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts6.Repos.Hooks.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Hooks.Reply.ListHeaders, [GitHub.Hook]>
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.Hooks.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Hooks.Reply.CreateHeaders, GitHub.Hook>
            func get(owner: Swift.String, repo: Swift.String, hookId: Int64) async throws(GitHub.Failure) -> GitHub.Hook
            func update(owner: Swift.String, repo: Swift.String, hookId: Int64, _ request: GitHubContracts6.Repos.Hooks.Request.Update) async throws(GitHub.Failure) -> GitHub.Hook
            func delete(owner: Swift.String, repo: Swift.String, hookId: Int64) async throws(GitHub.Failure)
            func pings(owner: Swift.String, repo: Swift.String, hookId: Int64) async throws(GitHub.Failure)
            func tests(owner: Swift.String, repo: Swift.String, hookId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts6.Repos.Hooks: HTTP.Interface {}

extension GitHubContracts6.Repos.Hooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "hooks"
        HTTP.Query.form(GitHubContracts6.Repos.Hooks.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Hooks.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.Hook].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Hooks.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.Hook].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Hooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "hooks"
        HTTP.Body.json(GitHubContracts6.Repos.Hooks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts6.Repos.Hooks.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.Hook.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts6.Repos.Hooks.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.Hook.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts6.Repos.Hooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
    }
}

extension GitHubContracts6.Repos.Hooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        HTTP.Body.json(GitHubContracts6.Repos.Hooks.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.Hooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
    }
}

extension GitHubContracts6.Repos.Hooks.Pings: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        "pings"
    }
}

extension GitHubContracts6.Repos.Hooks.Tests: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "hooks"
        \.hookId
        "tests"
    }
}

extension GitHubContracts6.Repos.Hooks {
    public enum Request {}
}

extension GitHubContracts6.Repos.Hooks.Request {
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

extension GitHubContracts6.Repos.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var config: GitHubContracts6.Repos.Hooks.Request.Create.Config?
        public var events: [Swift.String]?
        public var active: Bool?

        public init(name: Swift.String? = nil, config: GitHubContracts6.Repos.Hooks.Request.Create.Config? = nil, events: [Swift.String]? = nil, active: Bool? = nil) {
            self.name = name
            self.config = config
            self.events = events
            self.active = active
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: GitHub.WebhookConfig?
        public var events: [Swift.String]?
        public var addEvents: [Swift.String]?
        public var removeEvents: [Swift.String]?
        public var active: Bool?

        public init(config: GitHub.WebhookConfig? = nil, events: [Swift.String]? = nil, addEvents: [Swift.String]? = nil, removeEvents: [Swift.String]? = nil, active: Bool? = nil) {
            self.config = config
            self.events = events
            self.addEvents = addEvents
            self.removeEvents = removeEvents
            self.active = active
        }
    }
}

extension GitHubContracts6.Repos.Hooks {
    public enum Reply {}
}

extension GitHubContracts6.Repos.Hooks.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Hooks.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var contentType: Swift.String?
        public var secret: Swift.String?
        public var insecureSsl: GitHub.WebhookConfigInsecureSsl?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, contentType: Swift.String? = nil, secret: Swift.String? = nil, insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil) {
            self.url = url
            self.contentType = contentType
            self.secret = secret
            self.insecureSsl = insecureSsl
        }
    }
}

extension GitHubContracts6.Repos.Hooks.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts6.Repos.Hooks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}
