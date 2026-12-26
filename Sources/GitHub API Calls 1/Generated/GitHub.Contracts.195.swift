public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Codespaces.Access {
    public struct SelectedUsers: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Codespaces.Access {
    public var selectedUsers: GitHub.Path.Orgs.Item.Codespaces.Access.SelectedUsers { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Codespaces.Access.SelectedUsers {
    public func create(selectedUsernames: [Swift.String]) async throws(GitHub.Failure) {
        try await self.contract.orgs.codespaces.access.selectedUsers.create(org: self.org, GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Create(selectedUsernames: selectedUsernames))
    }

    public func delete(selectedUsernames: [Swift.String]) async throws(GitHub.Failure) {
        try await self.contract.orgs.codespaces.access.selectedUsers.delete(org: self.org, GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Request.Delete(selectedUsernames: selectedUsernames))
    }
}
