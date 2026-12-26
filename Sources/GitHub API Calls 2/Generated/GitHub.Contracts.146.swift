public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
    public struct Repo: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let codeqlVariantAnalysisId: Int64
        package let repoOwner: Swift.String
        package let repoName: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
    public func repo(_ repoOwner: Swift.String, _ repoName: Swift.String) -> GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis.Repo {
        .init(contract: contract, owner: owner, repo: repo, codeqlVariantAnalysisId: codeqlVariantAnalysisId, repoOwner: repoOwner, repoName: repoName)
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis.Repo {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysisRepoTask {
        try await self.contract.repos.codeScanning.codeql.variantAnalyses.repos.get(
            owner: self.owner,
            repo: self.repo,
            codeqlVariantAnalysisId: self.codeqlVariantAnalysisId,
            repoOwner: self.repoOwner,
            repoName: self.repoName
        )
    }
}
