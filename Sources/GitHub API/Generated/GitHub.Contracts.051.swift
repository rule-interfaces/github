public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct Issue: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let issueNumber: Int64
    }
}

extension GitHub.Path.Repos.Item {
    public func issue(_ issueNumber: Int64) -> GitHub.Path.Repos.Item.Issue { .init(contract: contract, owner: owner, repo: repo, issueNumber: issueNumber) }
}

extension GitHub.Path.Repos.Item.Issue {
    public func get() async throws(GitHub.Failure) -> GitHub.Issue { try await self.contract.repos.issues.get(owner: self.owner, repo: self.repo, issueNumber: self.issueNumber) }

    public func update(
        title: GitHubContracts6.Repos.Issues.Request.Update.Title? = nil,
        body: Swift.String? = nil,
        assignee: Swift.String? = nil,
        state: GitHubContracts6.Repos.Issues.Request.Update.State? = nil,
        status: Swift.String? = nil,
        stateReason: GitHubContracts6.Repos.Issues.Request.Update.StateReason? = nil,
        duplicateIssueId: Int64? = nil,
        milestone: GitHubContracts6.Repos.Issues.Request.Update.Milestone? = nil,
        labels: [GitHubContracts6.Repos.Issues.Request.Update.Labels]? = nil,
        assignees: [GitHubContracts6.Repos.Issues.Request.Update.Assignees]? = nil,
        issueFieldValues: [GitHubContracts6.Repos.Issues.Request.Update.IssueFieldValues]? = nil,
        type: GitHubContracts6.Repos.Issues.Request.Update.TypeValue? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts6.Repos.Issues.Reply.Update {
        try await self.contract.repos.issues.update(
            owner: self.owner,
            repo: self.repo,
            issueNumber: self.issueNumber,
            GitHubContracts6.Repos.Issues.Request.Update(
                title: title,
                body: body,
                assignee: assignee,
                state: state,
                status: status,
                stateReason: stateReason,
                duplicateIssueId: duplicateIssueId,
                milestone: milestone,
                labels: labels,
                assignees: assignees,
                issueFieldValues: issueFieldValues,
                type: type
            )
        )
    }
}
