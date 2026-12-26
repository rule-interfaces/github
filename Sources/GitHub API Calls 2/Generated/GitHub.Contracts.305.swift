public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Stats {
    public struct PunchCard: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Stats {
    public var punchCard: GitHub.Path.Repos.Item.Stats.PunchCard { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Stats.PunchCard {
    public func list() async throws(GitHub.Failure) -> [[Int64]]? { try await self.contract.repos.stats.punchCard.list(owner: self.owner, repo: self.repo).body }

    public func listReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [[Int64]]?> {
        try await self.contract.repos.stats.punchCard.list(owner: self.owner, repo: self.repo)
    }
}
