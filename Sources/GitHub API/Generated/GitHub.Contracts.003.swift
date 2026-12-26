public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2

extension GitHub.Path.Repos.Item {
    public struct Zipball: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var zipball: GitHub.Path.Repos.Item.Zipball { .init(contract: contract, owner: owner, repo: repo) }
}
