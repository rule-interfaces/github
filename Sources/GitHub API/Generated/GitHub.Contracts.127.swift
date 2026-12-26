public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types

extension GitHub.Path.User.Codespaces.Secret {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let secretName: Swift.String
    }
}

extension GitHub.Path.User.Codespaces.Secret {
    public var repositories: GitHub.Path.User.Codespaces.Secret.Repositories { .init(contract: contract, secretName: secretName) }
}

extension GitHub.Path.User.Codespaces.Secret.Repositories {
    public func list() async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Secrets.Repositories.Reply.List {
        try await self.contract.user.codespaces.secrets.repositories.list(secretName: self.secretName)
    }

    public func replace(selectedRepositoryIds: [Int64]) async throws(GitHub.Failure) {
        try await self.contract.user.codespaces.secrets.repositories.replace(
            secretName: self.secretName,
            GitHubContracts10.User.Codespaces.Secrets.Repositories.Request.ReplaceSecretNameRequest(selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
