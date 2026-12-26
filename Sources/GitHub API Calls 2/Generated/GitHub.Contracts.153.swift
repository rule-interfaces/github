public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Analysis: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let analysisId: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public func analysis(_ analysisId: Int64) -> GitHub.Path.Repos.Item.CodeScanning.Analysis { .init(contract: contract, owner: owner, repo: repo, analysisId: analysisId) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Analysis {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningAnalysis {
        try await self.contract.repos.codeScanning.analyses.get(owner: self.owner, repo: self.repo, analysisId: self.analysisId)
    }

    public func delete(confirmDelete: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.CodeScanningAnalysisDeletion {
        try await self.contract.repos.codeScanning.analyses.delete(
            owner: self.owner,
            repo: self.repo,
            analysisId: self.analysisId,
            GitHubContracts5.Repos.CodeScanning.Analyses.Request.DeleteQuery(confirmDelete: confirmDelete)
        )
    }
}
