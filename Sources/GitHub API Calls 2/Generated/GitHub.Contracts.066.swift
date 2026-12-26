public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct ForkPrWorkflowsPrivateRepos: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var forkPrWorkflowsPrivateRepos: GitHub.Path.Repos.Item.Actions.Permissions.ForkPrWorkflowsPrivateRepos { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.ForkPrWorkflowsPrivateRepos {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsForkPrWorkflowsPrivateRepos {
        try await self.contract.repos.actions.permissions.forkPrWorkflowsPrivateRepos.get(owner: self.owner, repo: self.repo)
    }

    public func replace(
        runWorkflowsFromForkPullRequests: Bool,
        sendWriteTokensToWorkflows: Bool? = nil,
        sendSecretsAndVariables: Bool? = nil,
        requireApprovalForForkPrWorkflows: Bool? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.forkPrWorkflowsPrivateRepos.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Request.Replace(
                runWorkflowsFromForkPullRequests: runWorkflowsFromForkPullRequests,
                sendWriteTokensToWorkflows: sendWriteTokensToWorkflows,
                sendSecretsAndVariables: sendSecretsAndVariables,
                requireApprovalForForkPrWorkflows: requireApprovalForForkPrWorkflows
            )
        )
    }
}
