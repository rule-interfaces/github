public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Branch: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func branch(_ branch: Swift.String) -> GitHub.Path.Repos.Item.Branch { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch {
    public func get() async throws(GitHub.Failure) -> GitHub.BranchWithProtection { try await self.contract.repos.branches.get(owner: self.owner, repo: self.repo, branch: self.branch) }

    public func rename(newName: Swift.String) async throws(GitHub.Failure) -> GitHub.BranchWithProtection {
        try await self.contract.repos.branches.rename(owner: self.owner, repo: self.repo, branch: self.branch, GitHubContracts4.Repos.Branches.Request.Rename(newName: newName))
    }
}
