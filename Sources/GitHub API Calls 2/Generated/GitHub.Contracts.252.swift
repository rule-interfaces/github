public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct Milestones: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var milestones: GitHub.Path.Repos.Item.Milestones { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Milestones {
    public func list(
        state: GitHubContracts6.Repos.Milestones.Request.ListQuery.State? = nil,
        sort: GitHubContracts6.Repos.Milestones.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts6.Repos.Milestones.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Milestone] {
        try await self.contract.repos.milestones.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Milestones.Request.ListQuery(state: state, sort: sort, direction: direction, perPage: perPage, page: page)
        ).body
    }

    public func create(
        title: Swift.String,
        state: GitHubContracts6.Repos.Milestones.Request.Create.State? = nil,
        description: Swift.String? = nil,
        dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> GitHub.Milestone {
        try await self.contract.repos.milestones.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Milestones.Request.Create(title: title, state: state, description: description, dueOn: dueOn)
        ).body
    }

    public func listReply(
        state: GitHubContracts6.Repos.Milestones.Request.ListQuery.State? = nil,
        sort: GitHubContracts6.Repos.Milestones.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts6.Repos.Milestones.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Reply.ListHeaders, [GitHub.Milestone]> {
        try await self.contract.repos.milestones.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Milestones.Request.ListQuery(state: state, sort: sort, direction: direction, perPage: perPage, page: page)
        )
    }

    public func createReply(
        title: Swift.String,
        state: GitHubContracts6.Repos.Milestones.Request.Create.State? = nil,
        description: Swift.String? = nil,
        dueOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Reply.CreateHeaders, GitHub.Milestone> {
        try await self.contract.repos.milestones.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Milestones.Request.Create(title: title, state: state, description: description, dueOn: dueOn)
        )
    }
}
