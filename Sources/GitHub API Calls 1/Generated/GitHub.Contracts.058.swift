public import GitHub

extension GitHub.Path {
    public struct MarketplaceListing: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var marketplaceListing: GitHub.Path.MarketplaceListing { .init(contract: contract) }
}

extension GitHub.Path.MarketplaceListing {
    public struct Accounts: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.MarketplaceListing {
    public var accounts: GitHub.Path.MarketplaceListing.Accounts { .init(contract: contract) }
}
