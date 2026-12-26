public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_7
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item {
    public struct Stack: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let stackNumber: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func stack(_ stackNumber: Int64) -> GitHub.Path.Repos.Item.Stack { .init(contract: contract, owner: owner, repo: repo, stackNumber: stackNumber) }
}

extension GitHub.Path.Repos.Item.Stack {
    public func get() async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Get {
        try await self.contract.repos.stacks.get(owner: self.owner, repo: self.repo, stackNumber: self.stackNumber)
    }

    public func add(pullRequests: [Int64]) async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Add {
        try await self.contract.repos.stacks.add(owner: self.owner, repo: self.repo, stackNumber: self.stackNumber, GitHubContracts7.Repos.Stacks.Request.Add(pullRequests: pullRequests))
    }

    public func unstack() async throws(GitHub.Failure) -> GitHubContracts7.Repos.Stacks.Reply.Unstack? {
        try await self.contract.repos.stacks.unstack(owner: self.owner, repo: self.repo, stackNumber: self.stackNumber).body
    }

    public func unstackReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts7.Repos.Stacks.Reply.Unstack?> {
        try await self.contract.repos.stacks.unstack(owner: self.owner, repo: self.repo, stackNumber: self.stackNumber)
    }
}
