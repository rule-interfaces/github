public import GitHub

extension GitHub.Path.MarketplaceListing {
    public struct Stubbed: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.MarketplaceListing {
    public var stubbed: GitHub.Path.MarketplaceListing.Stubbed { .init(contract: contract) }
}

extension GitHub.Path.MarketplaceListing.Stubbed {
    public struct Accounts: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.MarketplaceListing.Stubbed {
    public var accounts: GitHub.Path.MarketplaceListing.Stubbed.Accounts { .init(contract: contract) }
}
