public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types
public import JSON

extension GitHub.Path {
    public struct Credentials: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var credentials: GitHub.Path.Credentials { .init(contract: contract) }
}

extension GitHub.Path.Credentials {
    public struct Revoke: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Credentials {
    public var revoke: GitHub.Path.Credentials.Revoke { .init(contract: contract) }
}

extension GitHub.Path.Credentials.Revoke {
    public func create(credentials: [Swift.String]) async throws(GitHub.Failure) -> JSON {
        try await self.contract.credentials.revoke.create(GitHubContracts9.Credentials.Revoke.Request.Create(credentials: credentials))
    }
}
