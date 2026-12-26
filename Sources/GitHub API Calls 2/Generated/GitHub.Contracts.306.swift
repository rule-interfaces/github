public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct Statuses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var statuses: GitHub.Path.Repos.Item.Statuses { .init(contract: contract, owner: owner, repo: repo) }
}
