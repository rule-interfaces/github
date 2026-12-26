public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Commit {
    public struct BranchesWhereHead: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let commitSha: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commit {
    public var branchesWhereHead: GitHub.Path.Repos.Item.Commit.BranchesWhereHead { .init(contract: contract, owner: owner, repo: repo, commitSha: commitSha) }
}

extension GitHub.Path.Repos.Item.Commit.BranchesWhereHead {
    public func list() async throws(GitHub.Failure) -> [GitHub.BranchShort] {
        try await self.contract.repos.commits.branchesWhereHead.list(owner: self.owner, repo: self.repo, commitSha: self.commitSha)
    }
}
