public import GitHub
public import GitHub_API_Calls_1

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let codeqlVariantAnalysisId: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
    public var repos: GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis.Repos { .init(contract: contract, owner: owner, repo: repo, codeqlVariantAnalysisId: codeqlVariantAnalysisId) }
}
