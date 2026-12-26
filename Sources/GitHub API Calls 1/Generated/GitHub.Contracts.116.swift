public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public struct SelectedActions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public var selectedActions: GitHub.Path.Orgs.Item.Actions.Permissions.SelectedActions { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions.SelectedActions {
    public func get() async throws(GitHub.Failure) -> GitHub.SelectedActions { try await self.contract.orgs.actions.permissions.selectedActions.get(org: self.org) }

    public func replace(githubOwnedAllowed: Bool? = nil, verifiedAllowed: Bool? = nil, patternsAllowed: [Swift.String]? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.selectedActions.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Request.Replace(githubOwnedAllowed: githubOwnedAllowed, verifiedAllowed: verifiedAllowed, patternsAllowed: patternsAllowed)
        )
    }
}
