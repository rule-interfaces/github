public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Attestations {
    public struct BulkList: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Attestations {
    public var bulkList: GitHub.Path.Users.Item.Attestations.BulkList { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Attestations.BulkList {
    public func create(
        _ query: GitHubContracts10.Users.Attestations.BulkList.Request.CreateQuery,
        _ request: GitHubContracts10.Users.Attestations.BulkList.Request.Create
    ) async throws(GitHub.Failure) -> GitHubContracts10.Users.Attestations.BulkList.Reply.Create {
        try await self.contract.users.attestations.bulkList.create(username: self.username, query, request)
    }
}
