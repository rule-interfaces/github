public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct ContentsStep: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let path: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func contents(_ path: Swift.String) -> GitHub.Path.Repos.Item.ContentsStep { .init(contract: contract, owner: owner, repo: repo, path: path) }
}

extension GitHub.Path.Repos.Item.ContentsStep {
    public func get(ref: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Contents.Reply.Get {
        try await self.contract.repos.contents.get(owner: self.owner, repo: self.repo, path: self.path, GitHubContracts5.Repos.Contents.Request.GetQuery(ref: ref))
    }

    public func replace(
        message: Swift.String,
        content: Swift.String,
        sha: Swift.String? = nil,
        branch: Swift.String? = nil,
        committer: GitHubContracts5.Repos.Contents.Request.Replace.Committer? = nil,
        author: GitHubContracts5.Repos.Contents.Request.Replace.Author? = nil
    ) async throws(GitHub.Failure) -> GitHub.FileCommit {
        try await self.contract.repos.contents.replace(
            owner: self.owner,
            repo: self.repo,
            path: self.path,
            GitHubContracts5.Repos.Contents.Request.Replace(message: message, content: content, sha: sha, branch: branch, committer: committer, author: author)
        ).body
    }

    public func delete(
        message: Swift.String,
        sha: Swift.String,
        branch: Swift.String? = nil,
        committer: GitHubContracts5.Repos.Contents.Request.Delete.Committer? = nil,
        author: GitHubContracts5.Repos.Contents.Request.Delete.Author? = nil
    ) async throws(GitHub.Failure) -> GitHub.FileCommit {
        try await self.contract.repos.contents.delete(
            owner: self.owner,
            repo: self.repo,
            path: self.path,
            GitHubContracts5.Repos.Contents.Request.Delete(message: message, sha: sha, branch: branch, committer: committer, author: author)
        )
    }

    public func replaceReply(
        message: Swift.String,
        content: Swift.String,
        sha: Swift.String? = nil,
        branch: Swift.String? = nil,
        committer: GitHubContracts5.Repos.Contents.Request.Replace.Committer? = nil,
        author: GitHubContracts5.Repos.Contents.Request.Replace.Author? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.FileCommit> {
        try await self.contract.repos.contents.replace(
            owner: self.owner,
            repo: self.repo,
            path: self.path,
            GitHubContracts5.Repos.Contents.Request.Replace(message: message, content: content, sha: sha, branch: branch, committer: committer, author: author)
        )
    }
}
