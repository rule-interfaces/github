public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Git {
    public struct Blobs: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public var blobs: GitHub.Path.Repos.Item.Git.Blobs { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Git.Blobs {
    public func create(content: Swift.String, encoding: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ShortBlob {
        try await self.contract.repos.git.blobs.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Git.Blobs.Request.Create(content: content, encoding: encoding)).body
    }

    public func createReply(
        content: Swift.String,
        encoding: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Blobs.Reply.CreateHeaders, GitHub.ShortBlob> {
        try await self.contract.repos.git.blobs.create(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Git.Blobs.Request.Create(content: content, encoding: encoding))
    }
}
