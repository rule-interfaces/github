public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Team {
    public struct Members: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
    }
}

extension GitHub.Path.Team {
    public var members: GitHub.Path.Team.Members { .init(contract: contract, teamId: teamId) }
}

extension GitHub.Path.Team.Members {
    public func list(role: GitHubContracts9.Teams.Members.Request.ListQuery.Role? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.TeamMember] {
        try await self.contract.teams.members.list(teamId: self.teamId, GitHubContracts9.Teams.Members.Request.ListQuery(role: role, perPage: perPage, page: page)).body
    }

    public func listReply(
        role: GitHubContracts9.Teams.Members.Request.ListQuery.Role? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Teams.Members.Reply.ListHeaders, [GitHub.TeamMember]> {
        try await self.contract.teams.members.list(teamId: self.teamId, GitHubContracts9.Teams.Members.Request.ListQuery(role: role, perPage: perPage, page: page))
    }
}
