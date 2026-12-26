public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Team.Memberships {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
        package let username: Swift.String
    }
}

extension GitHub.Path.Team.Memberships {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Team.Memberships.Item { .init(contract: contract, teamId: teamId, username: username) }
}

extension GitHub.Path.Team.Memberships.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamMembership { try await self.contract.teams.memberships.get(teamId: self.teamId, username: self.username) }

    public func replace(role: GitHubContracts9.Teams.Memberships.Request.Replace.Role? = nil) async throws(GitHub.Failure) -> GitHub.TeamMembership {
        try await self.contract.teams.memberships.replace(teamId: self.teamId, username: self.username, GitHubContracts9.Teams.Memberships.Request.Replace(role: role))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.teams.memberships.delete(teamId: self.teamId, username: self.username) }
}
