public import Coder
public import GitHub
public import GitHub_API_Contracts_8
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Agents.Repo {
    public struct Tasks: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Agents.Repo {
    public var tasks: GitHub.Path.Agents.Repo.Tasks { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Agents.Repo.Tasks {
    public func get(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creatorId: [Int64]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery {
        try await self.contract.agents.repos.tasks.get(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery(
                perPage: perPage,
                page: page,
                sort: sort,
                direction: direction,
                state: state,
                isArchived: isArchived,
                since: since,
                creatorId: creatorId
            )
        ).body
    }

    public func create(
        prompt: Swift.String,
        model: Swift.String? = nil,
        customAgent: Swift.String? = nil,
        createPullRequest: Bool? = nil,
        baseRef: Swift.String? = nil,
        headRef: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Tasks.Reply.Create {
        try await self.contract.agents.repos.tasks.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Tasks.Request.Create(prompt: prompt, model: model, customAgent: customAgent, createPullRequest: createPullRequest, baseRef: baseRef, headRef: headRef)
        )
    }

    public func getReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        sort: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Sort? = nil,
        direction: GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery.Direction? = nil,
        state: Swift.String? = nil,
        isArchived: Bool? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creatorId: [Int64]? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQueryHeaders, GitHubContracts8.Agents.Repos.Tasks.Reply.GetOwnerRepoQuery> {
        try await self.contract.agents.repos.tasks.get(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts8.Agents.Repos.Tasks.Request.GetOwnerRepoQuery(
                perPage: perPage,
                page: page,
                sort: sort,
                direction: direction,
                state: state,
                isArchived: isArchived,
                since: since,
                creatorId: creatorId
            )
        )
    }
}
