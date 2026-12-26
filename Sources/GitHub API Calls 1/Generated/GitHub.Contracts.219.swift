public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Organization28Day {
    public struct Latest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Organization28Day {
    public var latest: GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Organization28Day.Latest { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.Organization28Day.Latest {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotUsageMetrics28DayReport { try await self.contract.orgs.copilot.metrics.reports.organization28Day.latest.get(org: self.org) }
}
