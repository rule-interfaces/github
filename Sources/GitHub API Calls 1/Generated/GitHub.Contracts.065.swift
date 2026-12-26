public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.MarketplaceListing {
    public struct Account: Sendable {
        package let contract: GitHubContracts.API
        package let accountId: Int64
    }
}

extension GitHub.Path.MarketplaceListing {
    public func account(_ accountId: Int64) -> GitHub.Path.MarketplaceListing.Account { .init(contract: contract, accountId: accountId) }
}

extension GitHub.Path.MarketplaceListing.Account {
    public func get() async throws(GitHub.Failure) -> GitHub.MarketplacePurchase { try await self.contract.marketplaceListing.accounts.get(accountId: self.accountId) }
}
