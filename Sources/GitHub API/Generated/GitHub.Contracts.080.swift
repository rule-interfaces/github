public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Milestone {
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let milestoneNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Milestone {
    public var labels: GitHub.Path.Repos.Item.Milestone.Labels { .init(contract: contract, owner: owner, repo: repo, milestoneNumber: milestoneNumber) }
}

extension GitHub.Path.Repos.Item.Milestone.Labels {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Label] {
        try await self.contract.repos.milestones.labels.list(
            owner: self.owner,
            repo: self.repo,
            milestoneNumber: self.milestoneNumber,
            GitHubContracts6.Repos.Milestones.Labels.Request.ListQuery(perPage: perPage, page: page)
        ).body
    }

    public func listReply(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Milestones.Labels.Reply.ListHeaders, [GitHub.Label]> {
        try await self.contract.repos.milestones.labels.list(
            owner: self.owner,
            repo: self.repo,
            milestoneNumber: self.milestoneNumber,
            GitHubContracts6.Repos.Milestones.Labels.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}
