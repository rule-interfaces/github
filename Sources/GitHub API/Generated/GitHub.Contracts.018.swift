public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public var users: GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Users { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Users {
    public func list() async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.branches.protection.restrictions.users.list(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func create(users: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.branches.protection.restrictions.users.create(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Request.Create(users: users)
        )
    }

    public func replace(users: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.branches.protection.restrictions.users.replace(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Request.Replace(users: users)
        )
    }

    public func delete(users: [Swift.String]) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.repos.branches.protection.restrictions.users.delete(
            owner: self.owner,
            repo: self.repo,
            branch: self.branch,
            GitHubContracts4.Repos.Branches.Protection.Restrictions.Users.Request.Delete(users: users)
        )
    }
}
