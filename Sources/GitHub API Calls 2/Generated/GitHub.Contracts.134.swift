public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Repos.Item.CodeQuality {
    public struct Finding: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let findingNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.CodeQuality {
    public func finding(_ findingNumber: Int64) -> GitHub.Path.Repos.Item.CodeQuality.Finding { .init(contract: contract, owner: owner, repo: repo, findingNumber: findingNumber) }
}

extension GitHub.Path.Repos.Item.CodeQuality.Finding {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeQualityFinding {
        try await self.contract.repos.codeQuality.findings.get(owner: self.owner, repo: self.repo, findingNumber: self.findingNumber)
    }
}
