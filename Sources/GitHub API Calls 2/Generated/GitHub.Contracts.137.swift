public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct AiScan: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public var aiScan: GitHub.Path.Repos.Item.CodeScanning.AiScan { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.CodeScanning.AiScan {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanEnablement { try await self.contract.repos.codeScanning.aiScan.get(owner: self.owner, repo: self.repo) }

    public func update(
        prScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.PrScan? = nil,
        repositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.RepositoryScan? = nil,
        scheduledRepositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.ScheduledRepositoryScan? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanEnablement {
        try await self.contract.repos.codeScanning.aiScan.update(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update(prScan: prScan, repositoryScan: repositoryScan, scheduledRepositoryScan: scheduledRepositoryScan)
        )
    }
}
