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

extension GitHubContracts8.App.Hook {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get() async throws(GitHub.Failure) -> GitHub.WebhookConfig
            func update(_ request: GitHubContracts8.App.Hook.Config.Request.Update) async throws(GitHub.Failure) -> GitHub.WebhookConfig
        }
    }
}

extension GitHubContracts8.App.Hook.Config: HTTP.Interface {}

extension GitHubContracts8.App.Hook.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/hook/config"
    }
}

extension GitHubContracts8.App.Hook.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "app/hook/config"
        HTTP.Body.json(GitHubContracts8.App.Hook.Config.Request.Update.self)
    }
}

extension GitHubContracts8.App.Hook.Config {
    public enum Request {}
}

extension GitHubContracts8.App.Hook.Config.Request {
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
