public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public struct SelectedUsers: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public var selectedUsers: GitHub.Path.Orgs.Item.Copilot.Billing.SelectedUsers { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing.SelectedUsers {
    public func create(selectedUsernames: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply.Create {
        try await self.contract.orgs.copilot.billing.selectedUsers.create(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Create(selectedUsernames: selectedUsernames))
    }

    public func delete(selectedUsernames: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply.Delete {
        try await self.contract.orgs.copilot.billing.selectedUsers.delete(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Delete(selectedUsernames: selectedUsernames))
    }
}
