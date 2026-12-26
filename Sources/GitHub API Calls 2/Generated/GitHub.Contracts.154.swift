public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.CodeScanning {
    public struct Sarif: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let sarifId: Swift.String
    }
}

extension GitHub.Path.Repos.Item.CodeScanning {
    public func sarif(_ sarifId: Swift.String) -> GitHub.Path.Repos.Item.CodeScanning.Sarif { .init(contract: contract, owner: owner, repo: repo, sarifId: sarifId) }
}

extension GitHub.Path.Repos.Item.CodeScanning.Sarif {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeScanningSarifsStatus {
        try await self.contract.repos.codeScanning.sarifs.get(owner: self.owner, repo: self.repo, sarifId: self.sarifId)
    }
}
