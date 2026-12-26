public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Team {
    public struct Memberships: Sendable {
        package let contract: GitHubContracts.API
        package let teamId: Int64
    }
}

extension GitHub.Path.Team {
    public var memberships: GitHub.Path.Team.Memberships { .init(contract: contract, teamId: teamId) }
}
