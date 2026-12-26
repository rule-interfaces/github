public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Codespaces {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Codespaces {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Repos.Item.Codespaces.Secret { .init(contract: contract, owner: owner, repo: repo, secretName: secretName) }
}

extension GitHub.Path.Repos.Item.Codespaces.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.RepoCodespacesSecret {
        try await self.contract.repos.codespaces.secrets.get(owner: self.owner, repo: self.repo, secretName: self.secretName)
    }

    public func replace(encryptedValue: Swift.String? = nil, keyId: Swift.String? = nil) async throws(GitHub.Failure) {
        _ = try await self.contract.repos.codespaces.secrets.replace(
            owner: self.owner,
            repo: self.repo,
            secretName: self.secretName,
            GitHubContracts5.Repos.Codespaces.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.codespaces.secrets.delete(owner: self.owner, repo: self.repo, secretName: self.secretName) }

    public func replaceReply(encryptedValue: Swift.String? = nil, keyId: Swift.String? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.repos.codespaces.secrets.replace(
            owner: self.owner,
            repo: self.repo,
            secretName: self.secretName,
            GitHubContracts5.Repos.Codespaces.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId)
        )
    }
}
