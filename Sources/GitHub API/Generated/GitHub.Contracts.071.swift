public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issue {
    public struct Timeline: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item.Issue {
    public var timeline: GitHub.Path.Repos.Item.Issue.Timeline { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue.Timeline {
    public func list(perPage: Int64? = nil, page: Int64? = nil, exclude: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.TimelineIssueEvents] {
        try await self.contract.repos.issues.timeline.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Timeline.Request.ListQuery(perPage: perPage, page: page, exclude: exclude)
        ).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        exclude: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Timeline.Reply.ListHeaders, [GitHub.TimelineIssueEvents]> {
        try await self.contract.repos.issues.timeline.list(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Timeline.Request.ListQuery(perPage: perPage, page: page, exclude: exclude)
        )
    }
}
