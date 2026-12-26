public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public struct Apps: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public var apps: GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Apps { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Apps {
    public func list() async throws(GitHub.Failure) -> [GitHub.Integration?] {
        try await self.contract.repos.branches.protection.restrictions.apps.list(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func create(apps: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.Integration?] {
        try await self.contract.repos.branches.protection.restrictions.apps.create(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Create(apps: apps)
        )
    }

    public func replace(apps: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.Integration?] {
        try await self.contract.repos.branches.protection.restrictions.apps.replace(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Replace(apps: apps)
        )
    }

    public func delete(apps: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.Integration?] {
        try await self.contract.repos.branches.protection.restrictions.apps.delete(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Apps.Request.Delete(apps: apps)
        )
    }
}
