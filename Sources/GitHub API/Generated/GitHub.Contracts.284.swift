public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import IETF_RFC_3339

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public struct UserTeamsOneDay: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports {
    public var userTeamsOneDay: GitHub.Path.Enterprise.Copilot.Metrics.Reports.UserTeamsOneDay { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Metrics.Reports.UserTeamsOneDay {
    public func get(day: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(GitHub.Failure) -> GitHub.CopilotUsageMetricsminusOneDayReport {
        try await self.contract.enterprises.copilot.metrics.reports.userTeamsOneDay.get(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UserTeamsOneDay.Request.GetQuery(day: day)
        )
    }
}
