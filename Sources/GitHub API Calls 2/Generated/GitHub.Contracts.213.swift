public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Git.MatchingRefs {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Git.MatchingRefs {
    public func callAsFunction(_ ref: Swift.String) -> GitHub.Path.Repos.Item.Git.MatchingRefs.Item { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Git.MatchingRefs.Item {
    public func list() async throws(GitHub.Failure) -> [GitHub.GitRef] { try await self.contract.repos.git.matchingRefs.list(owner: self.owner, repo: self.repo, ref: self.ref).body }

    public func listReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Git.MatchingRefs.Reply.ListHeaders, [GitHub.GitRef]> {
        try await self.contract.repos.git.matchingRefs.list(owner: self.owner, repo: self.repo, ref: self.ref)
    }
}
