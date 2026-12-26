public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Environment {
    public struct DeploymentBranchPolicies: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Environment {
    public var deploymentBranchPolicies: GitHub.Path.Repos.Item.Environment.DeploymentBranchPolicies { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment.DeploymentBranchPolicies {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Reply.List {
        try await self.contract.repos.environments.deploymentBranchPolicies.list(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.ListQuery(perPage: perPage, page: page)
        )
    }

    public func create(
        name: Swift.String,
        type: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create.TypeValue? = nil
    ) async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy {
        try await self.contract.repos.environments.deploymentBranchPolicies.create(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create(name: name, type: type)
        )
    }
}
