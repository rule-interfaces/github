public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item.Settings.Billing.Usage {
    public struct Summary: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Settings.Billing.Usage {
    public var summary: GitHub.Path.Users.Item.Settings.Billing.Usage.Summary { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Settings.Billing.Usage.Summary {
    public func get(
        year: Int64? = nil,
        month: Int64? = nil,
        day: Int64? = nil,
        repository: Swift.String? = nil,
        product: Swift.String? = nil,
        sku: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.BillingUsageSummaryReportUser {
        try await self.contract.users.settings.billing.usage.summary.get(
            username: self.username,
            GitHubContracts10.Users.Settings.Billing.Usage.Summary.Request.GetQuery(year: year, month: month, day: day, repository: repository, product: product, sku: sku)
        )
    }
}
