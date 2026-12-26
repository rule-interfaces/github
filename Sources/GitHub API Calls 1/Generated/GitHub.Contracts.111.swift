public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions {
    public struct Permissions: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions {
    public var permissions: GitHub.Path.Orgs.Item.Actions.Permissions { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Permissions {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsOrganizationPermissions { try await self.contract.orgs.actions.permissions.get(org: self.org) }

    public func replace(
        enabledRepositories: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.EnabledRepositories,
        allowedActions: GitHubContracts1.Orgs.Actions.Permissions.Request.Replace.AllowedActions? = nil,
        shaPinningRequired: Bool? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.permissions.replace(
            org: self.org,
            GitHubContracts1.Orgs.Actions.Permissions.Request.Replace(enabledRepositories: enabledRepositories, allowedActions: allowedActions, shaPinningRequired: shaPinningRequired)
        )
    }
}
