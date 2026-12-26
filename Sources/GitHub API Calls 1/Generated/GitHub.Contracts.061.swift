public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.MarketplaceListing.Stubbed {
    public struct Plans: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.MarketplaceListing.Stubbed {
    public var plans: GitHub.Path.MarketplaceListing.Stubbed.Plans { .init(contract: contract) }
}

extension GitHub.Path.MarketplaceListing.Stubbed.Plans {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.MarketplaceListingPlan] {
        try await self.contract.marketplaceListing.stubbed.plans.list(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.MarketplaceListing.Stubbed.Plans.Reply.ListHeaders, [GitHub.MarketplaceListingPlan]> {
        try await self.contract.marketplaceListing.stubbed.plans.list(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Request.ListQuery(perPage: perPage, page: page))
    }
}
