public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Team {
    public struct Invitations: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
    }
}

extension GitHub.Path.Team {
    public var invitations: GitHub.Path.Team.Invitations { .init(contract: contract, teamId: teamId) }
}

extension GitHub.Path.Team.Invitations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationInvitation] {
        try await self.contract.teams.invitations.list(teamId: self.teamId, GitHubContracts9.Teams.Invitations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts9.Teams.Invitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]> {
        try await self.contract.teams.invitations.list(teamId: self.teamId, GitHubContracts9.Teams.Invitations.Request.ListQuery(perPage: perPage, page: page))
    }
}
