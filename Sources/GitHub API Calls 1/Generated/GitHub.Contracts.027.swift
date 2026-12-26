public import GitHub
import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path {
    public struct App: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var app: GitHub.Path.App { .init(contract: contract) }
}

extension GitHub.Path.App {
    public func get(clientId: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Integration? { try await self.contract.app.get(GitHubContracts8.App.Request.GetQuery(clientId: clientId)) }
}
