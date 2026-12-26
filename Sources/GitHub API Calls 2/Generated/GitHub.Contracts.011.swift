public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Orgs.Item.Migration {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let migrationId: Int64
        package let repoName: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Migration {
    public func repo(_ repoName: Swift.String) -> GitHub.Path.Orgs.Item.Migration.Repo { .init(contract: contract, org: org, migrationId: migrationId, repoName: repoName) }
}
