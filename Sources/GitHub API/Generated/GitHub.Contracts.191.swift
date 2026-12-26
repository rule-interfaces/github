public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.Users.Item.Attestations {
    public struct DeleteRequest: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item.Attestations {
    public var deleteRequest: GitHub.Path.Users.Item.Attestations.DeleteRequest { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Attestations.DeleteRequest {
    public func create(_ request: GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody) async throws(GitHub.Failure) {
        try await self.contract.users.attestations.deleteRequest.create(username: self.username, request)
    }
}
