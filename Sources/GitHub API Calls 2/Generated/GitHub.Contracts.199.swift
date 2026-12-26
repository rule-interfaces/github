public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.DependencyGraph {
    public struct Sbom: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph {
    public var sbom: GitHub.Path.Repos.Item.DependencyGraph.Sbom { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Sbom {
    public func get() async throws(GitHub.Failure) -> GitHub.DependencyGraphSpdxSbom { try await self.contract.repos.dependencyGraph.sbom.get(owner: self.owner, repo: self.repo).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders, GitHub.DependencyGraphSpdxSbom> {
        try await self.contract.repos.dependencyGraph.sbom.get(owner: self.owner, repo: self.repo)
    }
}
