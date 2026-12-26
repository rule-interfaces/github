public import Byte
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Zipball {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Zipball {
    public func callAsFunction(_ ref: Swift.String) -> GitHub.Path.Repos.Item.Zipball.Item { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Zipball.Item {
    public func get() async throws(GitHub.Failure) -> [Byte]? { try await self.contract.repos.zipball.get(owner: self.owner, repo: self.repo, ref: self.ref).body }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts7.Repos.Zipball.Reply.GetHeaders, [Byte]?> {
        try await self.contract.repos.zipball.get(owner: self.owner, repo: self.repo, ref: self.ref)
    }
}
