public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Installation {
    public struct Token: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Installation {
    public var token: GitHub.Path.Installation.Token { .init(contract: contract) }
}

extension GitHub.Path.Installation.Token {
    public func delete() async throws(GitHub.Failure) { try await self.contract.installation.token.delete() }
}
