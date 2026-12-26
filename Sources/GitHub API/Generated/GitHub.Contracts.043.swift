public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Environment {
    public struct BranchPolicy: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
        package let branchPolicyId: Int64
    }
}

extension GitHub.Path.Repos.Item.Environment {
    public func branchPolicy(_ branchPolicyId: Int64) -> GitHub.Path.Repos.Item.Environment.BranchPolicy {
        .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName, branchPolicyId: branchPolicyId)
    }
}

extension GitHub.Path.Repos.Item.Environment.BranchPolicy {
    public func get() async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy {
        try await self.contract.repos.environments.deploymentBranchPolicies.get(owner: self.owner, repo: self.repo, environmentName: self.environmentName, branchPolicyId: self.branchPolicyId)
    }

    public func replace(name: Swift.String) async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy {
        try await self.contract.repos.environments.deploymentBranchPolicies.replace(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            branchPolicyId: self.branchPolicyId,
            GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Replace(name: name)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.repos.environments.deploymentBranchPolicies.delete(owner: self.owner, repo: self.repo, environmentName: self.environmentName, branchPolicyId: self.branchPolicyId)
    }
}
