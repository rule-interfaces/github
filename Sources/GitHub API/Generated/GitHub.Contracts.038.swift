public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules {
    public struct Apps: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules {
    public var apps: GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules.Apps { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment.DeploymentProtectionRules.Apps {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Reply.List {
        try await self.contract.repos.environments.deploymentProtectionRules.apps.list(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.DeploymentProtectionRules.Apps.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}
