public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Pull {
    public struct Merge: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var merge: GitHub.Path.Repos.Item.Pull.Merge { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.Merge {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.pulls.merge.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber) }

    public func replace(
        commitTitle: Swift.String? = nil,
        commitMessage: Swift.String? = nil,
        sha: Swift.String? = nil,
        mergeMethod: GitHubContracts7.Repos.Pulls.Merge.Request.Replace.MergeMethod? = nil
    ) async throws(GitHub.Failure) -> GitHub.PullRequestMergeResult {
        try await self.contract.repos.pulls.merge.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.Merge.Request.Replace(commitTitle: commitTitle, commitMessage: commitMessage, sha: sha, mergeMethod: mergeMethod)
        )
    }
}
