public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Pages {
    public struct Health: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pages {
    public var health: GitHub.Path.Repos.Item.Pages.Health { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pages.Health {
    public func get() async throws(GitHub.Failure) -> GitHubContracts6.Repos.Pages.Health.Reply.GetReply { try await self.contract.repos.pages.health.get(owner: self.owner, repo: self.repo).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts6.Repos.Pages.Health.Reply.GetReply> {
        try await self.contract.repos.pages.health.get(owner: self.owner, repo: self.repo)
    }
}
