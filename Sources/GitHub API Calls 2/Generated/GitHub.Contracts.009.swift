public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Orgs.Item.Migration {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Migration {
    public var repos: GitHub.Path.Orgs.Item.Migration.Repos { .init(contract: contract, org: org, migrationId: migrationId) }
}
