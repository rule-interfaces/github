public import GitHub

extension GitHub.Path.MarketplaceListing.Stubbed {
    public struct Plan: Sendable {
        package let contract: GitHubContracts.API
        package let planId: Int64
    }
}

extension GitHub.Path.MarketplaceListing.Stubbed {
    public func plan(_ planId: Int64) -> GitHub.Path.MarketplaceListing.Stubbed.Plan { .init(contract: contract, planId: planId) }
}
