public import Coder
public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public struct OrganizationOneDay: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports {
    public var organizationOneDay: GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.OrganizationOneDay { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Copilot.Metrics.Reports.OrganizationOneDay {
    public func get(day: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(GitHub.Failure) -> GitHub.CopilotUsageMetricsminusOneDayReport? {
        try await self.contract.orgs.copilot.metrics.reports.organizationOneDay.get(org: self.org, GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay.Request.GetQuery(day: day)).body
    }

    public func getReply(day: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotUsageMetricsminusOneDayReport?> {
        try await self.contract.orgs.copilot.metrics.reports.organizationOneDay.get(org: self.org, GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay.Request.GetQuery(day: day))
    }
}
