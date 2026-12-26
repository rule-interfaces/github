public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item.Settings.Billing.AiCredit {
    public struct Usage: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Settings.Billing.AiCredit {
    public var usage: GitHub.Path.Users.Item.Settings.Billing.AiCredit.Usage { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Settings.Billing.AiCredit.Usage {
    public func get(
        year: Int64? = nil,
        month: Int64? = nil,
        day: Int64? = nil,
        model: Swift.String? = nil,
        product: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.BillingAiCreditUsageReportUser {
        try await self.contract.users.settings.billing.aiCredit.usage.get(
            username: self.username,
            GitHubContracts10.Users.Settings.Billing.AiCredit.Usage.Request.GetQuery(year: year, month: month, day: day, model: model, product: product)
        )
    }
}
