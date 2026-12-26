public import GitHub

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public struct PremiumRequest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public var premiumRequest: GitHub.Path.Organizations.Item.Settings.Billing.PremiumRequest { .init(contract: contract, org: org) }
}
