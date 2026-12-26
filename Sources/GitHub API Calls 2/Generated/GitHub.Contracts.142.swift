public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public struct VariantAnalyses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public var variantAnalyses: GitHub.Path.Repos.Item.CodeScanning.Codeql.VariantAnalyses { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.VariantAnalyses {
    public func create(
        language: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create.Language,
        queryPack: Swift.String,
        repositories: [Swift.String]? = nil,
        repositoryLists: [Swift.String]? = nil,
        repositoryOwners: [Swift.String]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysis {
        try await self.contract.repos.codeScanning.codeql.variantAnalyses.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create(
                language: language,
                queryPack: queryPack,
                repositories: repositories,
                repositoryLists: repositoryLists,
                repositoryOwners: repositoryOwners
            )
        )
    }
}
