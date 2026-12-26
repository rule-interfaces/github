public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct Access: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var access: GitHub.Path.Repos.Item.Actions.Permissions.Access { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.Access {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsWorkflowAccessToRepository { try await self.contract.repos.actions.permissions.access.get(owner: self.owner, repo: self.repo) }

    public func replace(accessLevel: GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace.AccessLevel) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.access.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.Access.Request.Replace(accessLevel: accessLevel)
        )
    }
}
