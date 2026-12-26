public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Organizations.Item.Settings.Billing.Usage {
    public struct Summary: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.Usage {
    public var summary: GitHub.Path.Organizations.Item.Settings.Billing.Usage.Summary { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.Usage.Summary {
    public func get(
        year: Int64? = nil,
        month: Int64? = nil,
        day: Int64? = nil,
        repository: Swift.String? = nil,
        product: Swift.String? = nil,
        sku: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.BillingUsageSummaryReportOrg {
        try await self.contract.organizations.settings.billing.usage.summary.get(
            org: self.org,
            GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Request.GetQuery(year: year, month: month, day: day, repository: repository, product: product, sku: sku)
        )
    }
}
