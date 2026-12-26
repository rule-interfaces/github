public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public struct SelectedActions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Actions.Permissions {
    public var selectedActions: GitHub.Path.Repos.Item.Actions.Permissions.SelectedActions { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Actions.Permissions.SelectedActions {
    public func get() async throws(GitHub.Failure) -> GitHub.SelectedActions { try await self.contract.repos.actions.permissions.selectedActions.get(owner: self.owner, repo: self.repo) }

    public func replace(githubOwnedAllowed: Bool? = nil, verifiedAllowed: Bool? = nil, patternsAllowed: [Swift.String]? = nil) async throws(GitHub.Failure) {
        try await self.contract.repos.actions.permissions.selectedActions.replace(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts4.Repos.Actions.Permissions.SelectedActions.Request.Replace(githubOwnedAllowed: githubOwnedAllowed, verifiedAllowed: verifiedAllowed, patternsAllowed: patternsAllowed)
        )
    }
}
