public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns {
    public struct DryRun: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let dryRunId: Int64
    }
}

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns {
    public func dryRun(_ dryRunId: Int64) -> GitHub.Path.Repos.Item.SecretScanning.CustomPatterns.DryRun { .init(contract: contract, owner: owner, repo: repo, dryRunId: dryRunId) }
}

extension GitHub.Path.Repos.Item.SecretScanning.CustomPatterns.DryRun {
    public func get() async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPatternBulkDryRunStatus {
        try await self.contract.repos.secretScanning.customPatterns.dryRuns.get(owner: self.owner, repo: self.repo, dryRunId: self.dryRunId)
    }

    public func delete() async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete {
        try await self.contract.repos.secretScanning.customPatterns.dryRuns.delete(owner: self.owner, repo: self.repo, dryRunId: self.dryRunId)
    }
}
