public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.Copilot.CloudAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply.Get
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CloudAgent.Configuration: HTTP.Interface {}

extension GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "copilot/cloud-agent/configuration"
    }
}

extension GitHubContracts5.Repos.Copilot.CloudAgent.Configuration {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabledTools: GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply.Get.EnabledTools
        public var requireActionsWorkflowApproval: Bool
        public var isFirewallEnabled: Bool
        public var isFirewallRecommendedAllowlistEnabled: Bool
        public var customAllowlist: [Swift.String]
        public var isAutomationsEnabled: Bool
        public var requireWriteAccessForAutomationTriggers: Bool
        public var mcpConfiguration: JSON?

        public init(
            enabledTools: GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply.Get.EnabledTools,
            requireActionsWorkflowApproval: Bool,
            isFirewallEnabled: Bool,
            isFirewallRecommendedAllowlistEnabled: Bool,
            customAllowlist: [Swift.String],
            isAutomationsEnabled: Bool,
            requireWriteAccessForAutomationTriggers: Bool,
            mcpConfiguration: JSON? = nil
        ) {
            self.enabledTools = enabledTools
            self.requireActionsWorkflowApproval = requireActionsWorkflowApproval
            self.isFirewallEnabled = isFirewallEnabled
            self.isFirewallRecommendedAllowlistEnabled = isFirewallRecommendedAllowlistEnabled
            self.customAllowlist = customAllowlist
            self.isAutomationsEnabled = isAutomationsEnabled
            self.requireWriteAccessForAutomationTriggers = requireWriteAccessForAutomationTriggers
            self.mcpConfiguration = mcpConfiguration
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CloudAgent.Configuration.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnabledTools: Hashable, Sendable, JSON.Coded {
        public var codeql: Bool
        public var copilotCodeReview: Bool
        public var secretScanning: Bool
        public var dependencyVulnerabilityChecks: Bool

        public init(codeql: Bool, copilotCodeReview: Bool, secretScanning: Bool, dependencyVulnerabilityChecks: Bool) {
            self.codeql = codeql
            self.copilotCodeReview = copilotCodeReview
            self.secretScanning = secretScanning
            self.dependencyVulnerabilityChecks = dependencyVulnerabilityChecks
        }
    }
}
