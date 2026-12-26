public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day {
    public struct Latest: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day {
    public var latest: GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day.Latest { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports.Enterprise28Day.Latest {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotUsageMetrics28DayReport {
        try await self.contract.enterprises.copilot.metrics.reports.enterprise28Day.latest.get(enterprise: self.enterprise)
    }
}
