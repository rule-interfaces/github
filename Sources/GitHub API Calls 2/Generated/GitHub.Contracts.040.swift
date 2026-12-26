public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Orgs.Item.Team {
    public struct Memberships: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team {
    public var memberships: GitHub.Path.Orgs.Item.Team.Memberships { .init(contract: contract, org: org, teamSlug: teamSlug) }
}
