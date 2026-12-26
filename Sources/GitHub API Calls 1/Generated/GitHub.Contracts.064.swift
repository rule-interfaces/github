public import GitHub
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.MarketplaceListing.Stubbed.Plan {
    public struct Accounts: Sendable {
        package let contract: GitHubContracts.API
        package let planId: Int64
    }
}

extension GitHub.Path.MarketplaceListing.Stubbed.Plan {
    public var accounts: GitHub.Path.MarketplaceListing.Stubbed.Plan.Accounts { .init(contract: contract, planId: planId) }
}

extension GitHub.Path.MarketplaceListing.Stubbed.Plan.Accounts {
    public func list(
        sort: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.MarketplacePurchase] {
        try await self.contract.marketplaceListing.stubbed.plans.accounts.list(
            planId: self.planId,
            GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        sort: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Reply.ListHeaders, [GitHub.MarketplacePurchase]> {
        try await self.contract.marketplaceListing.stubbed.plans.accounts.list(
            planId: self.planId,
            GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page)
        )
    }
}
