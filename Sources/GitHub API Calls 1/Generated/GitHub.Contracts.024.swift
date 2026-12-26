public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo.Pull {
    public struct AgentMerge: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pullNumber: Int64
    }
}

extension GitHub.Path.Agents.Repo.Pull {
    public var agentMerge: GitHub.Path.Agents.Repo.Pull.AgentMerge { .init(contract: contract, owner: owner, repo: repo, pullNumber: pullNumber) }
}

extension GitHub.Path.Agents.Repo.Pull.AgentMerge {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get {
        try await self.contract.agents.repos.pulls.agentMerge.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber).body
    }

    public func replace(
        allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.AllowedActions]
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace {
        try await self.contract.agents.repos.pulls.agentMerge.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace(allowedActions: allowedActions)
        ).body
    }

    public func delete() async throws(GitHub.Failure) { _ = try await self.contract.agents.repos.pulls.agentMerge.delete(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber) }

    public func getReply() async throws(GitHub.Failure)
        -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Get>
    {
        try await self.contract.agents.repos.pulls.agentMerge.get(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber)
    }

    public func replaceReply(
        allowedActions: [GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace.AllowedActions]
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.ReplaceHeaders, GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.Replace> {
        try await self.contract.agents.repos.pulls.agentMerge.replace(
            owner: self.owner,
            repo: self.repo,
            pullNumber: self.pullNumber,
            GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Request.Replace(allowedActions: allowedActions)
        )
    }

    public func deleteReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Pulls.AgentMerge.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.agents.repos.pulls.agentMerge.delete(owner: self.owner, repo: self.repo, pullNumber: self.pullNumber)
    }
}
