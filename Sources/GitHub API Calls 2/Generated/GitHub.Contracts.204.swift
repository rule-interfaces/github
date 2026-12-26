public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.DependencyGraph {
    public struct Basehead: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let basehead: Swift.String
    }
}

extension GitHub.Path.Repos.Item.DependencyGraph {
    public func basehead(_ basehead: Swift.String) -> GitHub.Path.Repos.Item.DependencyGraph.Basehead { .init(contract: contract, owner: owner, repo: repo, basehead: basehead) }
}

extension GitHub.Path.Repos.Item.DependencyGraph.Basehead {
    public func list(name: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List] {
        try await self.contract.repos.dependencyGraph.compare.list(
            owner: self.owner,
            repo: self.repo,
            basehead: self.basehead,
            GitHubContracts5.Repos.DependencyGraph.Compare.Request.ListQuery(name: name)
        ).body
    }

    public func listReply(
        name: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.DependencyGraph.Compare.Reply.ListHeaders, [GitHubContracts5.Repos.DependencyGraph.Compare.Reply.List]> {
        try await self.contract.repos.dependencyGraph.compare.list(
            owner: self.owner,
            repo: self.repo,
            basehead: self.basehead,
            GitHubContracts5.Repos.DependencyGraph.Compare.Request.ListQuery(name: name)
        )
    }
}
