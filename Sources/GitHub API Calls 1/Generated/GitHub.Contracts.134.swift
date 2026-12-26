public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Actions.Variables {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let name: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Variables {
    public func callAsFunction(_ name: Swift.String) -> GitHub.Path.Orgs.Item.Actions.Variables.Item { .init(contract: contract, org: org, name: name) }
}

extension GitHub.Path.Orgs.Item.Actions.Variables.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.OrganizationActionsVariable { try await self.contract.orgs.actions.variables.get(org: self.org, name: self.name) }

    public func update(
        name: Swift.String? = nil,
        value: Swift.String? = nil,
        visibility: GitHubContracts1.Orgs.Actions.Variables.Request.Update.Visibility? = nil,
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.orgs.actions.variables.update(
            org: self.org,
            name: self.name,
            GitHubContracts1.Orgs.Actions.Variables.Request.Update(name: name, value: value, visibility: visibility, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.actions.variables.delete(org: self.org, name: self.name) }
}
