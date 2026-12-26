public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Agents {
    public struct Secret: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let secretName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Agents {
    public func secret(_ secretName: Swift.String) -> GitHub.Path.Repos.Item.Agents.Secret { .init(contract: contract, owner: owner, repo: repo, secretName: secretName) }
}

extension GitHub.Path.Repos.Item.Agents.Secret {
    public func get() async throws(GitHub.Failure) -> GitHub.ActionsSecret { try await self.contract.repos.agents.secrets.get(owner: self.owner, repo: self.repo, secretName: self.secretName) }

    public func replace(encryptedValue: Swift.String, keyId: Swift.String) async throws(GitHub.Failure) {
        _ = try await self.contract.repos.agents.secrets.replace(
            owner: self.owner,
            repo: self.repo,
            secretName: self.secretName,
            GitHubContracts4.Repos.Agents.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.agents.secrets.delete(owner: self.owner, repo: self.repo, secretName: self.secretName) }

    public func replaceReply(encryptedValue: Swift.String, keyId: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.repos.agents.secrets.replace(
            owner: self.owner,
            repo: self.repo,
            secretName: self.secretName,
            GitHubContracts4.Repos.Agents.Secrets.Request.Replace(encryptedValue: encryptedValue, keyId: keyId)
        )
    }
}
