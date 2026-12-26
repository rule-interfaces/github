public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types

extension GitHub.Path.Repos.Item.Pull {
    public struct UpdateBranch: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public var updateBranch: GitHub.Path.Repos.Item.Pull.UpdateBranch { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Repos.Item.Pull.UpdateBranch {
    public func replace(expectedHeadSha: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Pulls.UpdateBranch.Reply.Replace {
        try await self.contract.repos.pulls.updateBranch.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts7.Repos.Pulls.UpdateBranch.Request.Replace(expectedHeadSha: expectedHeadSha)
        )
    }
}
