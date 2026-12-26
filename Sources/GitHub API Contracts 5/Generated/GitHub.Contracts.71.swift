public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ query: GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Reply.List
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment_protection_rules/apps"
        HTTP.Query.form(GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var availableCustomDeploymentProtectionRuleIntegrations: [GitHub.CustomDeploymentRuleApp]?

        public init(totalCount: Int64? = nil, availableCustomDeploymentProtectionRuleIntegrations: [GitHub.CustomDeploymentRuleApp]? = nil) {
            self.totalCount = totalCount
            self.availableCustomDeploymentProtectionRuleIntegrations = availableCustomDeploymentProtectionRuleIntegrations
        }
    }
}
