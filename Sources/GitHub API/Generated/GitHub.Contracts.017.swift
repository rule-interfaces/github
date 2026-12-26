public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let branch: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions {
    public var teams: GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Teams { .init(contract: contract, owner: owner, repo: repo, branch: branch) }
}

extension GitHub.Path.Repos.Item.Branch.Protection.Restrictions.Teams {
    public func list() async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.repos.branches.protection.restrictions.teams.list(owner: self.owner, repo: self.repo, branch: self.branch)
    }

    public func create(_ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.CreateBody) async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.repos.branches.protection.restrictions.teams.create(owner: self.owner, repo: self.repo, branch: self.branch, request)
    }

    public func replace(_ request: GitHubContracts4.Repos.Branches.Protection.Restrictions.Teams.Request.ReplaceBody) async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.repos.branches.protection.restrictions.teams.replace(owner: self.owner, repo: self.repo, branch: self.branch, request)
    }

    public func delete() async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.repos.branches.protection.restrictions.teams.delete(owner: self.owner, repo: self.repo, branch: self.branch)
    }
}
