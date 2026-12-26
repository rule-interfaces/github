public import Coder
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts2.Orgs.Hooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, hookId: Int64) async throws(GitHub.Failure) -> GitHub.WebhookConfig
            func update(org: Swift.String, hookId: Int64, _ request: GitHubContracts2.Orgs.Hooks.Config.Request.Update) async throws(GitHub.Failure) -> GitHub.WebhookConfig
        }
    }
}

extension GitHubContracts2.Orgs.Hooks.Config: HTTP.Interface {}

extension GitHubContracts2.Orgs.Hooks.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "hooks"
        \.hookId
        "config"
    }
}

extension GitHubContracts2.Orgs.Hooks.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "hooks"
        \.hookId
        "config"
        HTTP.Body.json(GitHubContracts2.Orgs.Hooks.Config.Request.Update.self)
    }
}

extension GitHubContracts2.Orgs.Hooks.Config {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Hooks.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
