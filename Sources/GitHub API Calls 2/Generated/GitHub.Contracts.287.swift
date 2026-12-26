public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns {
    public struct DryRuns: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns {
    public var dryRuns: GitHub.Path.Repos.Item.SecretScanning.CustomPatterns.DryRuns { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns.DryRuns {
    public func create(patterns: [GitHub.SecretScanningCustomPatternToDryRun]) async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Create {
        try await self.contract.repos.secretScanning.customPatterns.dryRuns.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Request.Create(patterns: patterns)
        )
    }
}
