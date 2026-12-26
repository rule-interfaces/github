public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.Repos.Item {
    public struct Issues: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public var issues: GitHub.Path.Repos.Item.Issues { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Issues {
    public func list(
        milestone: Swift.String? = nil,
        state: GitHubContracts6.Repos.Issues.Request.ListQuery.State? = nil,
        assignee: Swift.String? = nil,
        type: Swift.String? = nil,
        creator: Swift.String? = nil,
        mentioned: Swift.String? = nil,
        issueFieldValues: Swift.String? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts6.Repos.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts6.Repos.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.repos.issues.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Issues.Request.ListQuery(
                milestone: milestone,
                state: state,
                assignee: assignee,
                type: type,
                creator: creator,
                mentioned: mentioned,
                issueFieldValues: issueFieldValues,
                labels: labels,
                sort: sort,
                direction: direction,
                since: since,
                perPage: perPage,
                page: page
            )
        ).body
    }

    public func create(
        title: GitHubContracts6.Repos.Issues.Request.Create.Title,
        body: Swift.String? = nil,
        status: Swift.String? = nil,
        assignee: Swift.String? = nil,
        milestone: GitHubContracts6.Repos.Issues.Request.Create.Milestone? = nil,
        labels: [GitHubContracts6.Repos.Issues.Request.Create.Labels]? = nil,
        assignees: [Swift.String]? = nil,
        issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues]? = nil,
        type: Swift.String? = nil,
        parentIssueId: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.Issue {
        try await self.contract.repos.issues.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Issues.Request.Create(
                title: title,
                body: body,
                status: status,
                assignee: assignee,
                milestone: milestone,
                labels: labels,
                assignees: assignees,
                issueFieldValues: issueFieldValues,
                type: type,
                parentIssueId: parentIssueId
            )
        ).body
    }

    public func listReply(
        milestone: Swift.String? = nil,
        state: GitHubContracts6.Repos.Issues.Request.ListQuery.State? = nil,
        assignee: Swift.String? = nil,
        type: Swift.String? = nil,
        creator: Swift.String? = nil,
        mentioned: Swift.String? = nil,
        issueFieldValues: Swift.String? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts6.Repos.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts6.Repos.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.repos.issues.list(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Issues.Request.ListQuery(
                milestone: milestone,
                state: state,
                assignee: assignee,
                type: type,
                creator: creator,
                mentioned: mentioned,
                issueFieldValues: issueFieldValues,
                labels: labels,
                sort: sort,
                direction: direction,
                since: since,
                perPage: perPage,
                page: page
            )
        )
    }

    public func createReply(
        title: GitHubContracts6.Repos.Issues.Request.Create.Title,
        body: Swift.String? = nil,
        status: Swift.String? = nil,
        assignee: Swift.String? = nil,
        milestone: GitHubContracts6.Repos.Issues.Request.Create.Milestone? = nil,
        labels: [GitHubContracts6.Repos.Issues.Request.Create.Labels]? = nil,
        assignees: [Swift.String]? = nil,
        issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Create.IssueFieldValues]? = nil,
        type: Swift.String? = nil,
        parentIssueId: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Reply.CreateHeaders, GitHub.Issue> {
        try await self.contract.repos.issues.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Issues.Request.Create(
                title: title,
                body: body,
                status: status,
                assignee: assignee,
                milestone: milestone,
                labels: labels,
                assignees: assignees,
                issueFieldValues: issueFieldValues,
                type: type,
                parentIssueId: parentIssueId
            )
        )
    }
}
