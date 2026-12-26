public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Client.Token {
    public struct Scoped: Sendable {
        package let contract: GitHubContracts.API
        package let clientId: Swift.String
    }
}

extension GitHub.Path.Client.Token {
    public var scoped: GitHub.Path.Client.Token.Scoped { .init(contract: contract, clientId: clientId) }
}

extension GitHub.Path.Client.Token.Scoped {
    public func create(
        accessToken: Swift.String,
        target: Swift.String? = nil,
        targetId: Int64? = nil,
        repositories: [Swift.String]? = nil,
        repositoryIds: [Int64]? = nil,
        permissions: GitHub.AppPermissions? = nil
    ) async throws(GitHub.Failure) -> GitHub.Authorization {
        try await self.contract.applications.token.scoped.create(
            clientId: self.clientId,
            GitHubContracts9.Applications.Token.Scoped.Request.Create(
                accessToken: accessToken,
                target: target,
                targetId: targetId,
                repositories: repositories,
                repositoryIds: repositoryIds,
                permissions: permissions
            )
        )
    }
}
