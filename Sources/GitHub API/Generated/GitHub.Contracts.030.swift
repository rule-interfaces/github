public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct CompareStep: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let basehead: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func compare(_ basehead: Swift.String) -> GitHub.Path.Repos.Item.CompareStep { .init(contract: contract, owner: owner, repo: repo, basehead: basehead) }
}

extension GitHub.Path.Repos.Item.CompareStep {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHub.CommitComparison {
        try await self.contract.repos.compare.get(owner: self.owner, repo: self.repo, basehead: self.basehead, GitHubContracts5.Repos.Compare.Request.GetQuery(page: page, perPage: perPage)).body
    }

    public func getReply(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Compare.Reply.GetHeaders, GitHub.CommitComparison> {
        try await self.contract.repos.compare.get(owner: self.owner, repo: self.repo, basehead: self.basehead, GitHubContracts5.Repos.Compare.Request.GetQuery(page: page, perPage: perPage))
    }
}
