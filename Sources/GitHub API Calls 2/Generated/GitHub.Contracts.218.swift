public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Git {
    public struct Tags: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public var tags: GitHub.Path.Repos.Item.Git.Tags { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Git.Tags {
    public func create(
        tag: Swift.String,
        message: Swift.String,
        object: Swift.String,
        type: GitHubContracts6.Repos.Git.Tags.Request.Create.TypeValue,
        tagger: GitHubContracts6.Repos.Git.Tags.Request.Create.Tagger? = nil
    ) async throws(GitHub.Failure) -> GitHub.GitTag {
        try await self.contract.repos.git.tags.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Git.Tags.Request.Create(tag: tag, message: message, object: object, type: type, tagger: tagger)
        ).body
    }

    public func createReply(
        tag: Swift.String,
        message: Swift.String,
        object: Swift.String,
        type: GitHubContracts6.Repos.Git.Tags.Request.Create.TypeValue,
        tagger: GitHubContracts6.Repos.Git.Tags.Request.Create.Tagger? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.Tags.Reply.CreateHeaders, GitHub.GitTag> {
        try await self.contract.repos.git.tags.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Git.Tags.Request.Create(tag: tag, message: message, object: object, type: type, tagger: tagger)
        )
    }
}
