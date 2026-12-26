public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns {
    public struct DryRuns: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns {
    public var dryRuns: GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns.DryRuns { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns.DryRuns {
    public func create(
        patterns: [GitHub.SecretScanningCustomPatternToDryRun],
        selectedRepositoryIds: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Reply.Create {
        try await self.contract.orgs.secretScanning.customPatterns.dryRuns.create(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Request.Create(patterns: patterns, selectedRepositoryIds: selectedRepositoryIds)
        )
    }
}
