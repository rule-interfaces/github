public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Stats {
    public struct CodeFrequency: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Stats {
    public var codeFrequency: GitHub.Path.Repos.Item.Stats.CodeFrequency { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stats.CodeFrequency {
    public func list() async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stats.CodeFrequency.Reply.ListReply {
        try await self.contract.repos.stats.codeFrequency.list(owner: self.owner, repo: self.repo).body
    }

    public func listReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts7.Repos.Stats.CodeFrequency.Reply.ListReply> {
        try await self.contract.repos.stats.codeFrequency.list(owner: self.owner, repo: self.repo)
    }
}
