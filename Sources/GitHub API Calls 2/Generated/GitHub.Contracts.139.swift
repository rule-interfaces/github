public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Analyses: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var analyses: GitHub.Path.Repos.Item.CodeScanning.Analyses { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Analyses {
    public func list(
        toolName: Swift.String? = nil,
        toolGuid: Swift.String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        pr: Int64? = nil,
        ref: Swift.String? = nil,
        sarifId: Swift.String? = nil,
        direction: GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery.Direction? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeScanningAnalysis] {
        try await self.contract.repos.codeScanning.analyses.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.Analyses.Request.ListQuery(
                toolName: toolName,
                toolGuid: toolGuid,
                page: page,
                perPage: perPage,
                pr: pr,
                ref: ref,
                sarifId: sarifId,
                direction: direction
            )
        )
    }
}
