public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns {
    public struct DryRun: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let dryRunId: Int64
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns {
    public func dryRun(_ dryRunId: Int64) -> GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns.DryRun { .init(contract: contract, org: org, dryRunId: dryRunId) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.CustomPatterns.DryRun {
    public func get() async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPatternBulkDryRunStatus {
        try await self.contract.orgs.secretScanning.customPatterns.dryRuns.get(org: self.org, dryRunId: self.dryRunId)
    }

    public func delete() async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Reply.Delete {
        try await self.contract.orgs.secretScanning.customPatterns.dryRuns.delete(org: self.org, dryRunId: self.dryRunId)
    }
}
