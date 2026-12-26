public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Codeql: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var codeql: GitHub.Path.Repos.Item.CodeScanning.Codeql { .init(contract: contract, owner: owner, repo: repo) }
}
