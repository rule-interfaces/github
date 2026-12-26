public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Git {
    public struct Commit: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commitSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git {
    public func commit(_ commitSha: Swift.String) -> GitHub.Path.Repos.Item.Git.Commit { .init(contract: contract, owner: owner, repo: repo, commitSha: commitSha) }
}

extension GitHub.Path.Repos.Item.Git.Commit {
    public func get() async throws(GitHub.Failure) -> GitHub.GitCommit { try await self.contract.repos.git.commits.get(owner: self.owner, repo: self.repo, commitSha: self.commitSha) }
}
