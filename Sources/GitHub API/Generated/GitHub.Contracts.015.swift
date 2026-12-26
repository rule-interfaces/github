public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Branch.Protection {
    public struct Restrictions: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection {
    public var restrictions: GitHub.Path.Repos.Item.Branch.Protection.Restrictions { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public func get() async throws(GitHub.Failure) -> GitHub.BranchRestrictionPolicy {
        try await self.contract.repos.branches.protection.restrictions.get(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.branches.protection.restrictions.delete(owner: self.owner, repo: self.repo, branch: self.branch) }
}
