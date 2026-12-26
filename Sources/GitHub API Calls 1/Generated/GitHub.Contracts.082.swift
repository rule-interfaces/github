public import GitHub

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public struct AiCredit: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Organizations.Item.Settings.Billing {
    public var aiCredit: GitHub.Path.Organizations.Item.Settings.Billing.AiCredit { .init(contract: contract, org: org) }
}
