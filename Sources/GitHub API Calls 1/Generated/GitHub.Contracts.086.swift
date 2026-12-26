public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Organizations.Item.Settings.Billing.PremiumRequest {
    public struct Usage: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.PremiumRequest {
    public var usage: GitHub.Path.Organizations.Item.Settings.Billing.PremiumRequest.Usage { .init(contract: contract, org: org) }
}

extension GitHub.Path.Organizations.Item.Settings.Billing.PremiumRequest.Usage {
    public func get(
        year: Int64? = nil,
        month: Int64? = nil,
        day: Int64? = nil,
        user: Swift.String? = nil,
        model: Swift.String? = nil,
        product: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.BillingPremiumRequestUsageReportOrg {
        try await self.contract.organizations.settings.billing.premiumRequest.usage.get(
            org: self.org,
            GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Request.GetQuery(year: year, month: month, day: day, user: user, model: model, product: product)
        )
    }
}
