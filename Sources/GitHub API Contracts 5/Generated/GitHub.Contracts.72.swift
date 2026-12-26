public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentProtectionRules: DeploymentProtectionRules.Interface, Sendable {
        public protocol Interface {
            var apps: GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps { get }
            func list(owner: Swift.String, repo: Swift.String, environmentName: Swift.String) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Reply.List
            func create(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ request: GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.DeploymentProtectionRule
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, protectionRuleId: Int64) async throws(GitHub.Failure) -> GitHub.DeploymentProtectionRule
            func delete(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, protectionRuleId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment_protection_rules"
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment_protection_rules"
        HTTP.Body.json(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/environments/{}/deployment_protection_rules/apps")
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment_protection_rules"
        \.protectionRuleId
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment_protection_rules"
        \.protectionRuleId
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var integrationId: Int64?

        public init(integrationId: Int64? = nil) {
            self.integrationId = integrationId
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var customDeploymentProtectionRules: [GitHub.DeploymentProtectionRule]?

        public init(totalCount: Int64? = nil, customDeploymentProtectionRules: [GitHub.DeploymentProtectionRule]? = nil) {
            self.totalCount = totalCount
            self.customDeploymentProtectionRules = customDeploymentProtectionRules
        }
    }
}
