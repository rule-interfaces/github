public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Environment {
    public struct DeploymentProtectionRules: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment {
    public var deploymentProtectionRules: GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules {
    public func list() async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Reply.List {
        try await self.contract.repos.environments.deploymentProtectionRules.list(owner: self.owner, repo: self.repo, environmentName: self.environmentName)
    }

    public func create(integrationId: Int64? = nil) async throws(GitHub.Failure) -> GitHub.DeploymentProtectionRule {
        try await self.contract.repos.environments.deploymentProtectionRules.create(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Request.Create(integrationId: integrationId)
        )
    }
}
