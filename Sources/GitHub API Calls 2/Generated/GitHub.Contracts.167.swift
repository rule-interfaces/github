public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Collaborators {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Collaborators {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Repos.Item.Collaborators.Item { .init(contract: contract, owner: owner, repo: repo, username: username) }
}

extension GitHub.Path.Repos.Item.Collaborators.Item {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.collaborators.get(owner: self.owner, repo: self.repo, username: self.username) }

    public func replace(permission: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.RepositoryInvitation? {
        try await self.contract.repos.collaborators.replace(
            owner: self.owner,
            repo: self.repo,
            username: self.username,
            GitHubContracts5.Repos.Collaborators.Request.Replace(permission: permission)
        ).body
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.collaborators.delete(owner: self.owner, repo: self.repo, username: self.username) }

    public func replaceReply(permission: Swift.String? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.RepositoryInvitation?> {
        try await self.contract.repos.collaborators.replace(owner: self.owner, repo: self.repo, username: self.username, GitHubContracts5.Repos.Collaborators.Request.Replace(permission: permission))
    }
}
