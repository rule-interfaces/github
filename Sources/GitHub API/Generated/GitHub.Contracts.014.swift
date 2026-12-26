public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks {
    public struct Contexts: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks {
    public var contexts: GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks.Contexts { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.RequiredStatusChecks.Contexts {
    public func list() async throws(GitHub.Failure) -> [Swift.String] {
        try await self.contract.repos.branches.protection.requiredStatusChecks.contexts.list(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func create(_ request: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.CreateBody) async throws(GitHub.Failure) -> [Swift.String] {
        try await self.contract.repos.branches.protection.requiredStatusChecks.contexts.create(owner: self.owner, repo: self.repo, branch: self.branch, request)
    }

    public func replace(_ request: GitHubContracts4.Repos.Branches.Protection.RequiredStatusChecks.Contexts.Request.ReplaceBody) async throws(GitHub.Failure) -> [Swift.String] {
        try await self.contract.repos.branches.protection.requiredStatusChecks.contexts.replace(owner: self.owner, repo: self.repo, branch: self.branch, request)
    }

    public func delete() async throws(GitHub.Failure) -> [Swift.String] {
        try await self.contract.repos.branches.protection.requiredStatusChecks.contexts.delete(owner: self.owner, repo: self.repo, branch: self.branch)
    }
}
