import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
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

extension GitHubContracts8.Agents.Repos.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String
            ) async throws(GitHub.Failure)
                -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.Get>
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations/configuration"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders>,
                HTTP.Reply.JSON<GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.Get.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders.self),
                HTTP.Reply.JSON(GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.Get.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var automationsEnabled: Bool
        public var canManageAutomations: Bool
        public var allowReadAccessTriggers: Bool
        public var requireTriggerScopedWrites: Bool

        public init(automationsEnabled: Bool, canManageAutomations: Bool, allowReadAccessTriggers: Bool, requireTriggerScopedWrites: Bool) {
            self.automationsEnabled = automationsEnabled
            self.canManageAutomations = canManageAutomations
            self.allowReadAccessTriggers = allowReadAccessTriggers
            self.requireTriggerScopedWrites = requireTriggerScopedWrites
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Cache-Control"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: Swift.String?

        public init(cacheControl: Swift.String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}
