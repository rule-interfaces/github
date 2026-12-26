public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct ForkPrWorkflowsPrivateRepos: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var forkPrWorkflowsPrivateRepos: GitHub.Path.Orgs.Item.Actions.Permissions.ForkPrWorkflowsPrivateRepos { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.ForkPrWorkflowsPrivateRepos {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsForkPrWorkflowsPrivateRepos { try await self.contract.orgs.actions.permissions.forkPrWorkflowsPrivateRepos.get(org: self.org) }

    public func replace(
        runWorkflowsFromForkPullRequests: Bool,
        sendWriteTokensToWorkflows: Bool? = nil,
        sendSecretsAndVariables: Bool? = nil,
        requireApprovalForForkPrWorkflows: Bool? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.forkPrWorkflowsPrivateRepos.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Request.Replace(
                runWorkflowsFromForkPullRequests: runWorkflowsFromForkPullRequests,
                sendWriteTokensToWorkflows: sendWriteTokensToWorkflows,
                sendSecretsAndVariables: sendSecretsAndVariables,
                requireApprovalForForkPrWorkflows: requireApprovalForForkPrWorkflows
            )
        )
    }
}
