public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item {
    public struct Environment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let environmentName: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func environment(_ environmentName: Swift.String) -> GitHub.Path.Repos.Item.Environment { .init(contract: contract, owner: owner, repo: repo, environmentName: environmentName) }
}

extension GitHub.Path.Repos.Item.Environment {
    public func get() async throws(GitHub.Failure) -> GitHub.Environment { try await self.contract.repos.environments.get(owner: self.owner, repo: self.repo, environmentName: self.environmentName) }

    public func replace(
        waitTimer: Int64? = nil,
        preventSelfReview: Bool? = nil,
        reviewers: [GitHubContracts5.Repos.Environments.Request.Replace.Reviewers]? = nil,
        deploymentBranchPolicy: GitHub.DeploymentBranchPolicySettings? = nil
    ) async throws(GitHub.Failure) -> GitHub.Environment {
        try await self.contract.repos.environments.replace(
            owner: self.owner,
            repo: self.repo,
            environmentName: self.environmentName,
            GitHubContracts5.Repos.Environments.Request.Replace(waitTimer: waitTimer, preventSelfReview: preventSelfReview, reviewers: reviewers, deploymentBranchPolicy: deploymentBranchPolicy)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.environments.delete(owner: self.owner, repo: self.repo, environmentName: self.environmentName) }
}
