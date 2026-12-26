public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item {
    public struct CodeScanning: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var codeScanning: GitHub.Path.Repos.Item.CodeScanning { .init(contract: contract, owner: owner, repo: repo) }
}
