public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo.Automations {
    public struct Configuration: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo.Automations {
    public var configuration: GitHub.Path.Agents.Repo.Automations.Configuration { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.Automations.Configuration {
    public func get() async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.Get {
        try await self.contract.agents.repos.automations.configuration.get(owner: self.owner, repo: self.repo).body
    }

    public func getReply() async throws(GitHub.Failure)
        -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.GetHeaders, GitHubContracts8.Agents.Repos.Automations.Configuration.Reply.Get>
    {
        try await self.contract.agents.repos.automations.configuration.get(owner: self.owner, repo: self.repo)
    }
}
