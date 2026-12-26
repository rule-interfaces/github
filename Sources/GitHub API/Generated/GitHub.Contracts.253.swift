public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Client {
    public struct Token: Sendable {
        package let contract: GitHubContracts.API
        package let clientId: Swift.String
    }
}

extension GitHub.Path.Client {
    public var token: GitHub.Path.Client.Token { .init(contract: contract, clientId: clientId) }
}

extension GitHub.Path.Client.Token {
    public func create(accessToken: Swift.String) async throws(GitHub.Failure) -> GitHub.Authorization {
        try await self.contract.applications.token.create(clientId: self.clientId, GitHubContracts9.Applications.Token.Request.Create(accessToken: accessToken))
    }

    public func update(accessToken: Swift.String) async throws(GitHub.Failure) -> GitHub.Authorization {
        try await self.contract.applications.token.update(clientId: self.clientId, GitHubContracts9.Applications.Token.Request.Update(accessToken: accessToken))
    }

    public func delete(accessToken: Swift.String) async throws(GitHub.Failure) {
        try await self.contract.applications.token.delete(clientId: self.clientId, GitHubContracts9.Applications.Token.Request.Delete(accessToken: accessToken))
    }
}
