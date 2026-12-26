public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Invitation {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let invitationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Invitation {
    public var teams: GitHub.Path.Orgs.Item.Invitation.Teams { .init(contract: contract, org: org, invitationId: invitationId) }
}

extension GitHub.Path.Orgs.Item.Invitation.Teams {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.orgs.invitations.teams.list(
            org: self.org,
            invitationId: self.invitationId,
            GitHubContracts2.Orgs.Invitations.Teams.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Invitations.Teams.Reply.ListHeaders, [GitHub.Team]> {
        try await self.contract.orgs.invitations.teams.list(org: self.org, invitationId: self.invitationId, GitHubContracts2.Orgs.Invitations.Teams.Request.ListQuery(perPage: perPage, page: page))
    }
}
