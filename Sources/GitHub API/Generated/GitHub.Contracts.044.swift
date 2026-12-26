public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Environment {
    public struct ProtectionRule: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
        package let protectionRuleId: Int64
    }
}

extension GitHub.Path.Repos.Item.Environment {
    public func protectionRule(_ protectionRuleId: Int64) -> GitHub.Path.Repos.Item.Environment.ProtectionRule {
        .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName, protectionRuleId: protectionRuleId)
    }
}

extension GitHub.Path.Repos.Item.Environment.ProtectionRule {
    public func get() async throws(GitHub.Failure) -> GitHub.DeploymentProtectionRule {
        try await self.contract.repos.environments.deploymentProtectionRules.get(owner: self.owner, repo: self.repo, environmentName: self.environmentName, protectionRuleId: self.protectionRuleId)
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.environments.deploymentProtectionRules.delete(owner: self.owner, repo: self.repo, environmentName: self.environmentName, protectionRuleId: self.protectionRuleId)
    }
}
