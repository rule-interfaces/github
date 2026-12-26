public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public struct GenerateReport: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public var generateReport: GitHub.Path.Repos.Item.DependencyGraph.Sbom.GenerateReport { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom.GenerateReport {
    public func get() async throws(GitHub.Failure) -> GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Reply.Get {
        try await self.contract.repos.dependencyGraph.sbom.generateReport.get(owner: self.owner, repo: self.repo)
    }
}
