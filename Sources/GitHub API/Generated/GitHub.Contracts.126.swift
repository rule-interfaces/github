public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User.Codespaces {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let secretName: Swift.String
    }
}

extension GitHub.Path.User.Codespaces {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.User.Codespaces.Secret { .init(contract: contract, secretName: secretName) }
}

extension GitHub.Path.User.Codespaces.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.CodespacesSecret { try await self.contract.user.codespaces.secrets.get(secretName: self.secretName) }

    public func replace(
        keyId: Swift.String,
        encryptedValue: Swift.String? = nil,
        selectedRepositoryIds: [GitHubContracts10.User.Codespaces.Secrets.Request.Replace.SelectedRepositoryIds]? = nil
    ) async throws(GitHub.Failure) {
        _ = try await self.contract.user.codespaces.secrets.replace(
            secretName: self.secretName,
            GitHubContracts10.User.Codespaces.Secrets.Request.Replace(keyId: keyId, encryptedValue: encryptedValue, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.codespaces.secrets.delete(secretName: self.secretName) }

    public func replaceReply(
        keyId: Swift.String,
        encryptedValue: Swift.String? = nil,
        selectedRepositoryIds: [GitHubContracts10.User.Codespaces.Secrets.Request.Replace.SelectedRepositoryIds]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.user.codespaces.secrets.replace(
            secretName: self.secretName,
            GitHubContracts10.User.Codespaces.Secrets.Request.Replace(keyId: keyId, encryptedValue: encryptedValue, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
