public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct Pattern: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let patternId: Int64
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public func pattern(_ patternId: Int64) -> GitHub.Path.Repos.Item.SecretScanning.Pattern { .init(contract: contract, owner: owner, repo: repo, patternId: patternId) }
}

extension GitHub.Path.Repos.Item.SecretScanning.Pattern {
    public func update(
        pattern: Swift.String? = nil,
        startDelimiter: Swift.String? = nil,
        endDelimiter: Swift.String? = nil,
        mustMatch: [Swift.String]? = nil,
        mustNotMatch: [Swift.String]? = nil,
        customPatternVersion: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPattern {
        try await self.contract.repos.secretScanning.customPatterns.update(
            owner: self.owner,
            repo: self.repo,
            patternId: self.patternId,
            GitHubContracts7.Repos.SecretScanning.CustomPatterns.Request.Update(
                pattern: pattern,
                startDelimiter: startDelimiter,
                endDelimiter: endDelimiter,
                mustMatch: mustMatch,
                mustNotMatch: mustNotMatch,
                customPatternVersion: customPatternVersion
            )
        )
    }
}
