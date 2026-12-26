public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Invitations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var invitations: GitHub.Path.Orgs.Item.Invitations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Invitations {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        role: GitHubContracts2.Orgs.Invitations.Request.ListQuery.Role? = nil,
        invitationSource: GitHubContracts2.Orgs.Invitations.Request.ListQuery.InvitationSource? = nil
    ) async throws(GitHub.Failure) -> [GitHub.OrganizationInvitation] {
        try await self.contract.orgs.invitations.list(
            org: self.org,
            GitHubContracts2.Orgs.Invitations.Request.ListQuery(perPage: perPage, page: page, role: role, invitationSource: invitationSource)
        ).body
    }

    public func create(
        inviteeId: Int64? = nil,
        email: Swift.String? = nil,
        role: GitHubContracts2.Orgs.Invitations.Request.Create.Role? = nil,
        teamIds: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHub.OrganizationInvitation {
        try await self.contract.orgs.invitations.create(org: self.org, GitHubContracts2.Orgs.Invitations.Request.Create(inviteeId: inviteeId, email: email, role: role, teamIds: teamIds))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        role: GitHubContracts2.Orgs.Invitations.Request.ListQuery.Role? = nil,
        invitationSource: GitHubContracts2.Orgs.Invitations.Request.ListQuery.InvitationSource? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.Invitations.Reply.ListHeaders, [GitHub.OrganizationInvitation]> {
        try await self.contract.orgs.invitations.list(org: self.org, GitHubContracts2.Orgs.Invitations.Request.ListQuery(perPage: perPage, page: page, role: role, invitationSource: invitationSource))
    }
}
