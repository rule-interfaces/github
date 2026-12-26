public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Team {
    public struct Invitations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team {
    public var invitations: GitHub.Path.Orgs.Item.Team.Invitations { .init(contract: contract, org: org, teamSlug: teamSlug) }
}

extension GitHub.Path.Orgs.Item.Team.Invitations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.OrganizationInvitation] {
        try await self.contract.orgs.teams.invitations.list(org: self.org, teamSlug: self.teamSlug, GitHubContracts3.Orgs.Teams.Invitations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Teams.Invitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]> {
        try await self.contract.orgs.teams.invitations.list(org: self.org, teamSlug: self.teamSlug, GitHubContracts3.Orgs.Teams.Invitations.Request.ListQuery(perPage: perPage, page: page))
    }
}
