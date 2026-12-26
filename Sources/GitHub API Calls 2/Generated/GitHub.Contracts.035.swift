public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Team: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public func team(_ teamSlug: Swift.String) -> GitHub.Path.Orgs.Item.Team { .init(contract: contract, org: org, teamSlug: teamSlug) }
}

extension GitHub.Path.Orgs.Item.Team {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamFull { try await self.contract.orgs.teams.get(org: self.org, teamSlug: self.teamSlug) }

    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        privacy: GitHubContracts3.Orgs.Teams.Request.Update.Privacy? = nil,
        notificationSetting: GitHubContracts3.Orgs.Teams.Request.Update.NotificationSetting? = nil,
        permission: GitHubContracts3.Orgs.Teams.Request.Update.Permission? = nil,
        parentTeamId: Int64? = nil,
        parentTeamSlug: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.TeamFull {
        try await self.contract.orgs.teams.update(
            org: self.org,
            teamSlug: self.teamSlug,
            GitHubContracts3.Orgs.Teams.Request.Update(
                name: name,
                description: description,
                privacy: privacy,
                notificationSetting: notificationSetting,
                permission: permission,
                parentTeamId: parentTeamId,
                parentTeamSlug: parentTeamSlug
            )
        ).body
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.teams.delete(org: self.org, teamSlug: self.teamSlug) }

    public func updateReply(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        privacy: GitHubContracts3.Orgs.Teams.Request.Update.Privacy? = nil,
        notificationSetting: GitHubContracts3.Orgs.Teams.Request.Update.NotificationSetting? = nil,
        permission: GitHubContracts3.Orgs.Teams.Request.Update.Permission? = nil,
        parentTeamId: Int64? = nil,
        parentTeamSlug: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamFull> {
        try await self.contract.orgs.teams.update(
            org: self.org,
            teamSlug: self.teamSlug,
            GitHubContracts3.Orgs.Teams.Request.Update(
                name: name,
                description: description,
                privacy: privacy,
                notificationSetting: notificationSetting,
                permission: permission,
                parentTeamId: parentTeamId,
                parentTeamSlug: parentTeamSlug
            )
        )
    }
}
