public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pull {
    public struct MergeAsync: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var mergeAsync: GitHub.Path.Repos.Item.Pull.MergeAsync { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.MergeAsync {
    public func replace(
        commitTitle: Swift.String? = nil,
        commitMessage: Swift.String? = nil,
        sha: Swift.String? = nil,
        mergeMethod: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeMethod? = nil,
        mergeAction: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeAction? = nil,
        bypassRules: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequestMergeAsyncResult {
        try await self.contract.repos.pulls.mergeAsync.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace(
                commitTitle: commitTitle,
                commitMessage: commitMessage,
                sha: sha,
                mergeMethod: mergeMethod,
                mergeAction: mergeAction,
                bypassRules: bypassRules
            )
        ).body
    }

    public func replaceReply(
        commitTitle: Swift.String? = nil,
        commitMessage: Swift.String? = nil,
        sha: Swift.String? = nil,
        mergeMethod: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeMethod? = nil,
        mergeAction: GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace.MergeAction? = nil,
        bypassRules: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.PullRequestMergeAsyncResult> {
        try await self.contract.repos.pulls.mergeAsync.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.MergeAsync.Request.Replace(
                commitTitle: commitTitle,
                commitMessage: commitMessage,
                sha: sha,
                mergeMethod: mergeMethod,
                mergeAction: mergeAction,
                bypassRules: bypassRules
            )
        )
    }
}
