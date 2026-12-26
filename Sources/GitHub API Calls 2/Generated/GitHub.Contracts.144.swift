public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public struct CodeqlVariantAnalysis: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let codeqlVariantAnalysisId: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql {
    public func codeqlVariantAnalysis(_ codeqlVariantAnalysisId: Int64) -> GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
        .init(contract: contract, owner: owner, repo: repo, codeqlVariantAnalysisId: codeqlVariantAnalysisId)
    }
}

extension GitHub.Path.Repos.Item.CodeScanning.Codeql.CodeqlVariantAnalysis {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysis {
        try await self.contract.repos.codeScanning.codeql.variantAnalyses.get(owner: self.owner, repo: self.repo, codeqlVariantAnalysisId: self.codeqlVariantAnalysisId)
    }
}
