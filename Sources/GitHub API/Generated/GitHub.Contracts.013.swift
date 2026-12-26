public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Branch.Protection {
    public struct RequiredStatusChecks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection {
    public var requiredStatusChecks: GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks {
    public func get() async throws(GitHub.Failure) -> GitHub.StatusCheckPolicy {
        try await self.contract.repos.branches.protection.requiredStatusChecks.get(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func update(
        strict: Bool? = nil,
        contexts: [Swift.String]? = nil,
        checks: [GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update.Checks]? = nil
    ) async throws(GitHub.Failure) -> GitHub.StatusCheckPolicy {
        try await self.contract.repos.branches.protection.requiredStatusChecks.update(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Request.Update(strict: strict, contexts: contexts, checks: checks)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.branches.protection.requiredStatusChecks.delete(owner: self.owner, repo: self.repo, branch: self.branch) }
}
