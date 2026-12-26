public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Team {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Team {
    public func repo(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.Team.Repo { .init(contract: contract, teamId: teamId, owner: owner, repo: repo) }
}

extension GitHub.Path.Team.Repo {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamRepository? { try await self.contract.teams.repos.get(teamId: self.teamId, owner: self.owner, repo: self.repo).body }

    public func replace(permission: GitHubContracts9.Teams.Repos.Request.Replace.Permission? = nil) async throws(GitHub.Failure) {
        try await self.contract.teams.repos.replace(teamId: self.teamId, owner: self.owner, repo: self.repo, GitHubContracts9.Teams.Repos.Request.Replace(permission: permission))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.teams.repos.delete(teamId: self.teamId, owner: self.owner, repo: self.repo) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamRepository?> {
        try await self.contract.teams.repos.get(teamId: self.teamId, owner: self.owner, repo: self.repo)
    }
}
