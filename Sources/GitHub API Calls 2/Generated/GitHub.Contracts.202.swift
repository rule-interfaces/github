public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_5
public import GitHub_Types

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public struct SbomUuid: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let sbomUuid: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public func sbomUuid(_ sbomUuid: Swift.String) -> GitHub.Path.Repos.Item.DependencyGraph.Sbom.SbomUuid { .init(contract: contract, owner: owner, repo: repo, sbomUuid: sbomUuid) }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom.SbomUuid {
    public func get() async throws(GitHub.Failure) { try await self.contract.repos.dependencyGraph.sbom.fetchReport.get(owner: self.owner, repo: self.repo, sbomUuid: self.sbomUuid) }
}
