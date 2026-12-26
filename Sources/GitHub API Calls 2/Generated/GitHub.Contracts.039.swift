public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Team {
    public struct Members: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team {
    public var members: GitHub.Path.Orgs.Item.Team.Members { .init(contract: contract, org: org, teamSlug: teamSlug) }
}

extension GitHub.Path.Orgs.Item.Team.Members {
    public func list(role: GitHubContracts3.Orgs.Teams.Members.Request.ListQuery.Role? = nil, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.TeamMember] {
        try await self.contract.orgs.teams.members.list(org: self.org, teamSlug: self.teamSlug, GitHubContracts3.Orgs.Teams.Members.Request.ListQuery(role: role, perPage: perPage, page: page)).body
    }

    public func listReply(
        role: GitHubContracts3.Orgs.Teams.Members.Request.ListQuery.Role? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Teams.Members.Reply.ListHeaders, [GitHub.TeamMember]> {
        try await self.contract.orgs.teams.members.list(org: self.org, teamSlug: self.teamSlug, GitHubContracts3.Orgs.Teams.Members.Request.ListQuery(role: role, perPage: perPage, page: page))
    }
}
