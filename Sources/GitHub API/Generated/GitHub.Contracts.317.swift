public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path {
    public struct Account: Sendable {
        package let contract: GitHubContracts.API
        package let accountId: Int64
    }
}

extension GitHub.Path {
    public func account(_ accountId: Int64) -> GitHub.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension GitHub.Path.Account {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.User.Reply.GetAccountId { try await self.contract.user.get(accountId: self.accountId) }
}
