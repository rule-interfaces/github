public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo {
    public struct AutomationTags: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public var automationTags: GitHub.Path.Agents.Repo.AutomationTags { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.AutomationTags {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.List {
        try await self.contract.agents.repos.automationTags.list(owner: self.owner, repo: self.repo, GitHubContracts8.Agents.Repos.AutomationTags.Request.ListQuery(page: page, perPage: perPage)).body
    }

    public func create(name: Swift.String, idempotencyKey: Swift.String, description: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.AutomationTags.Reply.Create {
        try await self.contract.agents.repos.automationTags.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.AutomationTags.Request.Create(name: name, idempotencyKey: idempotencyKey, description: description)
        )
    }

    public func listReply(
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.AutomationTags.Reply.ListHeaders, GitHubContracts8.Agents.Repos.AutomationTags.Reply.List> {
        try await self.contract.agents.repos.automationTags.list(owner: self.owner, repo: self.repo, GitHubContracts8.Agents.Repos.AutomationTags.Request.ListQuery(page: page, perPage: perPage))
    }
}
