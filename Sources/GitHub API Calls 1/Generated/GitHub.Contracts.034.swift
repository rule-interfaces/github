public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.App {
    public struct Installation: Sendable {
        package let contract: GitHubContracts.API
        package let installationId: Int64
    }
}

extension GitHub.Path.App {
    public func installation(_ installationId: Int64) -> GitHub.Path.App.Installation { .init(contract: contract, installationId: installationId) }
}

extension GitHub.Path.App.Installation {
    public func get() async throws(GitHub.Failure) -> GitHub.Installation { try await self.contract.app.installations.get(installationId: self.installationId) }

    public func delete() async throws(GitHub.Failure) { try await self.contract.app.installations.delete(installationId: self.installationId) }

    public func accessTokens(
        _ query: GitHubContracts8.App.Installations.Request.AccessTokensQuery,
        _ request: GitHubContracts8.App.Installations.Request.AccessTokens
    ) async throws(GitHub.Failure) -> GitHub.InstallationToken {
        try await self.contract.app.installations.accessTokens(installationId: self.installationId, query, request)
    }
}
