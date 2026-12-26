public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public struct SelectedTeams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public var selectedTeams: GitHub.Path.Orgs.Item.Copilot.Billing.SelectedTeams { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing.SelectedTeams {
    public func create(selectedTeams: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Reply.Create {
        try await self.contract.orgs.copilot.billing.selectedTeams.create(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Request.Create(selectedTeams: selectedTeams))
    }

    public func delete(selectedTeams: [Swift.String]) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Reply.Delete {
        try await self.contract.orgs.copilot.billing.selectedTeams.delete(org: self.org, GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Request.Delete(selectedTeams: selectedTeams))
    }
}
