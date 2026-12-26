public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Orgs.Item.Team {
    public struct Copilot: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team {
    public var copilot: GitHub.Path.Orgs.Item.Team.Copilot { .init(contract: contract, org: org, teamSlug: teamSlug) }
}
