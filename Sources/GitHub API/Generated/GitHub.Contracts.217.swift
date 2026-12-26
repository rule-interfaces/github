public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Users.Item.Settings.Billing {
    public struct PremiumRequest: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Settings.Billing {
    public var premiumRequest: GitHub.Path.Users.Item.Settings.Billing.PremiumRequest { .init(contract: contract, username: username) }
}
