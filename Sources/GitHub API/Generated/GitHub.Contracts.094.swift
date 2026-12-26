public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Pull {
    public struct Uuid: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
        package let uuid: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pull {
    public func uuid(_ uuid: Swift.String) -> GitHub.Path.Repos.Item.Pull.Uuid { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber, uuid: uuid) }
}

extension GitHub.Path.Repos.Item.Pull.Uuid {
    public func get() async throws(GitHub.Failure) -> GitHub.PullRequestMergeAsyncResult {
        try await self.contract.repos.pulls.mergeAsync.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber, uuid: self.uuid)
    }
}
