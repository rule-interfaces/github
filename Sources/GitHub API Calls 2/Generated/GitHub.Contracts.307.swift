public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Statuses {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let sha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Statuses {
    public func callAsFunction(_ sha: Swift.String) -> GitHub.Path.Repos.Item.Statuses.Item { .init(contract: contract, owner: owner, repo: repo, sha: sha) }
}

extension GitHub.Path.Repos.Item.Statuses.Item {
    public func update(
        state: GitHubContracts7.Repos.Statuses.Request.Update.State,
        targetUrl: Swift.String? = nil,
        description: Swift.String? = nil,
        context: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.Status {
        try await self.contract.repos.statuses.update(
            owner: self.owner,
            repo: self.repo,
            sha: self.sha,
            GitHubContracts7.Repos.Statuses.Request.Update(state: state, targetUrl: targetUrl, description: description, context: context)
        ).body
    }

    public func updateReply(
        state: GitHubContracts7.Repos.Statuses.Request.Update.State,
        targetUrl: Swift.String? = nil,
        description: Swift.String? = nil,
        context: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Statuses.Reply.UpdateHeaders, GitHub.Status> {
        try await self.contract.repos.statuses.update(
            owner: self.owner,
            repo: self.repo,
            sha: self.sha,
            GitHubContracts7.Repos.Statuses.Request.Update(state: state, targetUrl: targetUrl, description: description, context: context)
        )
    }
}
