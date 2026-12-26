public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Branch.Protection {
    public struct RequiredSignatures: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection {
    public var requiredSignatures: GitHub.Path.Repos.Item.Branch.Protection.RequiredSignatures { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredSignatures {
    public func get() async throws(GitHub.Failure) -> GitHub.ProtectedBranchAdminEnforced {
        try await self.contract.repos.branches.protection.requiredSignatures.get(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func create() async throws(GitHub.Failure) -> GitHub.ProtectedBranchAdminEnforced {
        try await self.contract.repos.branches.protection.requiredSignatures.create(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.repos.branches.protection.requiredSignatures.delete(owner: self.owner, repo: self.repo, branch: self.branch) }
}
