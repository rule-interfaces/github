public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Team {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team {
    public func repo(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.Orgs.Item.Team.Repo { .init(contract: contract, org: org, teamSlug: teamSlug, owner: owner, repo: repo) }
}

extension GitHub.Path.Orgs.Item.Team.Repo {
    public func get() async throws(GitHub.Failure) -> GitHub.TeamRepository? {
        try await self.contract.orgs.teams.repos.get(org: self.org, teamSlug: self.teamSlug, owner: self.owner, repo: self.repo).body
    }

    public func replace(permission: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.teams.repos.replace(
            org: self.org,
            teamSlug: self.teamSlug,
            owner: self.owner,
            repo: self.repo,
            GitHubContracts3.Orgs.Teams.Repos.Request.Replace(permission: permission)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.teams.repos.delete(org: self.org, teamSlug: self.teamSlug, owner: self.owner, repo: self.repo) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.TeamRepository?> {
        try await self.contract.orgs.teams.repos.get(org: self.org, teamSlug: self.teamSlug, owner: self.owner, repo: self.repo)
    }
}
