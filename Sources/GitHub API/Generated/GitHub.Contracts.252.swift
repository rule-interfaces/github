public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Client {
    public struct Grant: Sendable {
        package let contract: GitHubContracts.API
        package let clientId: Swift.String
    }
}

extension GitHub.Path.Client {
    public var grant: GitHub.Path.Client.Grant { .init(contract: contract, clientId: clientId) }
}

extension GitHub.Path.Client.Grant {
    public func delete(accessToken: Swift.String) async throws(GitHub.Failure) {
        try await self.contract.applications.grant.delete(clientId: self.clientId, GitHubContracts9.Applications.Grant.Request.Delete(accessToken: accessToken))
    }
}
