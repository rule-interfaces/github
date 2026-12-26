public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Team.Memberships {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
        package let username: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team.Memberships {
    public func callAsFunction(_ username: Swift.String) -> GitHub.Path.Orgs.Item.Team.Memberships.Item { .init(contract: contract, org: org, teamSlug: teamSlug, username: username) }
}

extension GitHub.Path.Orgs.Item.Team.Memberships.Item {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamMembership { try await self.contract.orgs.teams.memberships.get(org: self.org, teamSlug: self.teamSlug, username: self.username) }

    public func replace(role: GitHubContracts3.Orgs.Teams.Memberships.Request.Replace.Role? = nil) async throws(GitHub.Failure) -> GitHub.TeamMembership {
        try await self.contract.orgs.teams.memberships.replace(org: self.org, teamSlug: self.teamSlug, username: self.username, GitHubContracts3.Orgs.Teams.Memberships.Request.Replace(role: role))
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.teams.memberships.delete(org: self.org, teamSlug: self.teamSlug, username: self.username) }
}
