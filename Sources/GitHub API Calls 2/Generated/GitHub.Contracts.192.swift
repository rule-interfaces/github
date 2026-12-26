public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.Dependabot.Updates {
    public struct MultiEcosystemGroups: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Dependabot.Updates {
    public var multiEcosystemGroups: GitHub.Path.Repos.Item.Dependabot.Updates.MultiEcosystemGroups { .init(contract: contract, owner: owner, repo: repo) }
}
