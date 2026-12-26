public import GitHub

extension GitHub.Path.Networks {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Networks {
    public func callAsFunction(_ owner: Swift.String, _ repo: Swift.String) -> GitHub.Path.Networks.Item { .init(contract: contract, owner: owner, repo: repo) }
}
