public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Teams: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var teams: GitHub.Path.Orgs.Item.Teams { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Teams {
    public func list(perPage: Int64? = nil, page: Int64? = nil, teamType: GitHubContracts3.Orgs.Teams.Request.ListQuery.TeamType? = nil) async throws(GitHub.Failure) -> [GitHub.Team] {
        try await self.contract.orgs.teams.list(org: self.org, GitHubContracts3.Orgs.Teams.Request.ListQuery(perPage: perPage, page: page, teamType: teamType)).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        maintainers: [Swift.String]? = nil,
        repoNames: [Swift.String]? = nil,
        privacy: GitHubContracts3.Orgs.Teams.Request.Create.Privacy? = nil,
        notificationSetting: GitHubContracts3.Orgs.Teams.Request.Create.NotificationSetting? = nil,
        permission: GitHubContracts3.Orgs.Teams.Request.Create.Permission? = nil,
        parentTeamId: Int64? = nil,
        parentTeamSlug: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.TeamFull {
        try await self.contract.orgs.teams.create(
            org: self.org,
            GitHubContracts3.Orgs.Teams.Request.Create(
                name: name,
                description: description,
                maintainers: maintainers,
                repoNames: repoNames,
                privacy: privacy,
                notificationSetting: notificationSetting,
                permission: permission,
                parentTeamId: parentTeamId,
                parentTeamSlug: parentTeamSlug
            )
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        teamType: GitHubContracts3.Orgs.Teams.Request.ListQuery.TeamType? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Teams.Reply.ListHeaders, [GitHub.Team]> {
        try await self.contract.orgs.teams.list(org: self.org, GitHubContracts3.Orgs.Teams.Request.ListQuery(perPage: perPage, page: page, teamType: teamType))
    }
}
