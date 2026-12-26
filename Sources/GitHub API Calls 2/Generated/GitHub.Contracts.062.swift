public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions {
    public struct Permissions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions {
    public var permissions: GitHub.Path.Repos.Item.Actions.Permissions { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsRepositoryPermissions { try await self.contract.repos.actions.permissions.get(owner: self.owner, repo: self.repo) }

    public func replace(enabled: Bool, allowedActions: GitHubContracts4.Repos.Actions.Permissions.Request.Replace.AllowedActions? = nil, shaPinningRequired: Bool? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.Request.Replace(enabled: enabled, allowedActions: allowedActions, shaPinningRequired: shaPinningRequired)
        )
    }
}
