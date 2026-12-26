public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.MarketplacePurchases {
    public struct Stubbed: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.MarketplacePurchases {
    public var stubbed: GitHub.Path.User.MarketplacePurchases.Stubbed { .init(contract: contract) }
}

extension GitHub.Path.User.MarketplacePurchases.Stubbed {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.UserMarketplacePurchase] {
        try await self.contract.user.marketplacePurchases.stubbed.list(GitHubContracts10.User.MarketplacePurchases.Stubbed.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.MarketplacePurchases.Stubbed.Reply.ListHeaders, [GitHub.UserMarketplacePurchase]> {
        try await self.contract.user.marketplacePurchases.stubbed.list(GitHubContracts10.User.MarketplacePurchases.Stubbed.Request.ListQuery(perPage: perPage, page: page))
    }
}
