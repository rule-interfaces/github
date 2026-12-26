public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Copilot {
    public struct Billing: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot {
    public var billing: GitHub.Path.Orgs.Item.Copilot.Billing { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Billing {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotOrganizationDetails { try await self.contract.orgs.copilot.billing.get(org: self.org) }
}
