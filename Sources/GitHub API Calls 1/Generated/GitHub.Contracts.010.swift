public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Agents.Repo {
    public struct Automations: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public var automations: GitHub.Path.Agents.Repo.Automations { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.Automations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        type: GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.TypeValue? = nil,
        tagId: Swift.String? = nil,
        isTagMembershipIncluded: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.List {
        try await self.contract.agents.repos.automations.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Automations.Request.ListQuery(page: page, perPage: perPage, type: type, tagId: tagId, isTagMembershipIncluded: isTagMembershipIncluded)
        ).body
    }

    public func create(
        name: Swift.String,
        prompt: Swift.String,
        triggers: GitHubContracts8.Agents.Repos.Automations.Request.Create.Triggers? = nil,
        model: Swift.String? = nil,
        reasoningEffort: GitHubContracts8.Agents.Repos.Automations.Request.Create.ReasoningEffort? = nil,
        tools: [Swift.String]? = nil,
        enabled: Bool? = nil,
        type: GitHubContracts8.Agents.Repos.Automations.Request.Create.TypeValue? = nil,
        requireActorWritePermission: Bool? = nil,
        continuousHistory: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Reply.Create {
        try await self.contract.agents.repos.automations.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Automations.Request.Create(
                name: name,
                prompt: prompt,
                triggers: triggers,
                model: model,
                reasoningEffort: reasoningEffort,
                tools: tools,
                enabled: enabled,
                type: type,
                requireActorWritePermission: requireActorWritePermission,
                continuousHistory: continuousHistory
            )
        )
    }

    public func listReply(
        page: Int64? = nil,
        perPage: Int64? = nil,
        type: GitHubContracts8.Agents.Repos.Automations.Request.ListQuery.TypeValue? = nil,
        tagId: Swift.String? = nil,
        isTagMembershipIncluded: Bool? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Automations.Reply.ListHeaders, GitHubContracts8.Agents.Repos.Automations.Reply.List> {
        try await self.contract.agents.repos.automations.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Automations.Request.ListQuery(page: page, perPage: perPage, type: type, tagId: tagId, isTagMembershipIncluded: isTagMembershipIncluded)
        )
    }
}
