public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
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
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hooks: Hooks.Interface, Sendable {
        public protocol Interface {
            var config: GitHubContracts2.Orgs.Hooks.Config { get }
            var deliveries: GitHubContracts2.Orgs.Hooks.Deliveries { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Hooks.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Hooks.Reply.ListHeaders, [GitHub.OrgHook]>
            func create(
                org: Swift.String,
                _ request: GitHubContracts2.Orgs.Hooks.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders, GitHub.OrgHook>
            func get(org: Swift.String, hookId: Int64) async throws(GitHub.Failure) -> GitHub.OrgHook
            func update(org: Swift.String, hookId: Int64, _ request: GitHubContracts2.Orgs.Hooks.Request.Update) async throws(GitHub.Failure) -> GitHub.OrgHook
            func delete(org: Swift.String, hookId: Int64) async throws(GitHub.Failure)
            func pings(org: Swift.String, hookId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Hooks: HTTP.Interface {}

extension GitHubContracts2.Orgs.Hooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "hooks"
        HTTP.Query.form(GitHubContracts2.Orgs.Hooks.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Hooks.Reply.ListHeaders>, HTTP.Reply.JSON<[GitHub.OrgHook].Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Hooks.Reply.ListHeaders.self), HTTP.Reply.JSON([GitHub.OrgHook].coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Hooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "hooks"
        HTTP.Body.json(GitHubContracts2.Orgs.Hooks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders>, HTTP.Reply.JSON<GitHub.OrgHook.Codec>>, GitHub.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders.self), HTTP.Reply.JSON(GitHub.OrgHook.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Hooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "hooks"
        \.hookId
    }
}

extension GitHubContracts2.Orgs.Hooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "hooks"
        \.hookId
        HTTP.Body.json(GitHubContracts2.Orgs.Hooks.Request.Update.self)
    }
}

extension GitHubContracts2.Orgs.Hooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "hooks"
        \.hookId
    }
}

extension GitHubContracts2.Orgs.Hooks.Pings: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "hooks"
        \.hookId
        "pings"
    }
}

extension GitHubContracts2.Orgs.Hooks {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Hooks.Request {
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

extension GitHubContracts2.Orgs.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var config: GitHubContracts2.Orgs.Hooks.Request.Create.Config
        public var events: [Swift.String]?
        public var active: Bool?

        public init(name: Swift.String, config: GitHubContracts2.Orgs.Hooks.Request.Create.Config, events: [Swift.String]? = nil, active: Bool? = nil) {
            self.name = name
            self.config = config
            self.events = events
            self.active = active
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: GitHubContracts2.Orgs.Hooks.Request.Update.Config?
        public var events: [Swift.String]?
        public var active: Bool?
        public var name: Swift.String?

        public init(config: GitHubContracts2.Orgs.Hooks.Request.Update.Config? = nil, events: [Swift.String]? = nil, active: Bool? = nil, name: Swift.String? = nil) {
            self.config = config
            self.events = events
            self.active = active
            self.name = name
        }
    }
}

extension GitHubContracts2.Orgs.Hooks {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Hooks.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Hooks.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var contentType: Swift.String?
        public var secret: Swift.String?
        public var insecureSsl: GitHub.WebhookConfigInsecureSsl?
        public var username: Swift.String?
        public var password: Swift.String?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            contentType: Swift.String? = nil,
            secret: Swift.String? = nil,
            insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil,
            username: Swift.String? = nil,
            password: Swift.String? = nil
        ) {
            self.url = url
            self.contentType = contentType
            self.secret = secret
            self.insecureSsl = insecureSsl
            self.username = username
            self.password = password
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders {
    public static var names: [Swift.String] { ["Location"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts2.Orgs.Hooks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Swift.String?

        public init(location: Swift.String? = nil) {
            self.location = location
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var contentType: Swift.String?
        public var secret: Swift.String?
        public var insecureSsl: GitHub.WebhookConfigInsecureSsl?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, contentType: Swift.String? = nil, secret: Swift.String? = nil, insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil) {
            self.url = url
            self.contentType = contentType
            self.secret = secret
            self.insecureSsl = insecureSsl
        }
    }
}
