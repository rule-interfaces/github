public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.SecretScanning {
    public struct Pattern: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let patternId: Int64
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning {
    public func pattern(_ patternId: Int64) -> GitHub.Path.Orgs.Item.SecretScanning.Pattern { .init(contract: contract, org: org, patternId: patternId) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.Pattern {
    public func update(
        pattern: Swift.String? = nil,
        startDelimiter: Swift.String? = nil,
        endDelimiter: Swift.String? = nil,
        mustMatch: [Swift.String]? = nil,
        mustNotMatch: [Swift.String]? = nil,
        customPatternVersion: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPattern {
        try await self.contract.orgs.secretScanning.customPatterns.update(
            org: self.org,
            patternId: self.patternId,
            GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Request.Update(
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
