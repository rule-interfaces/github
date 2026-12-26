public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.SecretScanning {
    public struct ScanHistory: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.SecretScanning {
    public var scanHistory: GitHub.Path.Repos.Item.SecretScanning.ScanHistory { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.SecretScanning.ScanHistory {
    public func get() async throws(GitHub.Failure) -> GitHub.SecretScanningScanHistory { try await self.contract.repos.secretScanning.scanHistory.get(owner: self.owner, repo: self.repo) }
}
