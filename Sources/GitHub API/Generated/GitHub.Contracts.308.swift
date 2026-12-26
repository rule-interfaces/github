public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path {
    public struct Team: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
    }
}

extension GitHub.Path {
    public func team(_ teamId: Int64) -> GitHub.Path.Team { .init(contract: contract, teamId: teamId) }
}

extension GitHub.Path.Team {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamFull { try await self.contract.teams.get(teamId: self.teamId) }

    public func update(
        name: Swift.String,
        description: Swift.String? = nil,
        privacy: GitHubContracts9.Teams.Request.Update.Privacy? = nil,
        notificationSetting: GitHubContracts9.Teams.Request.Update.NotificationSetting? = nil,
        permission: GitHubContracts9.Teams.Request.Update.Permission? = nil,
        parentTeamId: Int64? = nil,
        parentTeamSlug: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.TeamFull {
        try await self.contract.teams.update(
            teamId: self.teamId,
            GitHubContracts9.Teams.Request.Update(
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

    public func delete() async throws(GitHub.Failure) { try await self.contract.teams.delete(teamId: self.teamId) }

    public func updateReply(
        name: Swift.String,
        description: Swift.String? = nil,
        privacy: GitHubContracts9.Teams.Request.Update.Privacy? = nil,
        notificationSetting: GitHubContracts9.Teams.Request.Update.NotificationSetting? = nil,
        permission: GitHubContracts9.Teams.Request.Update.Permission? = nil,
        parentTeamId: Int64? = nil,
        parentTeamSlug: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamFull> {
        try await self.contract.teams.update(
            teamId: self.teamId,
            GitHubContracts9.Teams.Request.Update(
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
