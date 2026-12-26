public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_6
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Issues {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Issues {
    public var events: GitHub.Path.Repos.Item.Issues.Events { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Issues.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.IssueEvent] {
        try await self.contract.repos.issues.events.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoQuery(perPage: perPage, page: page)).body
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts6.Repos.Issues.Events.Reply.ListOwnerRepoQueryHeaders, [GitHub.IssueEvent]> {
        try await self.contract.repos.issues.events.list(owner: self.owner, repo: self.repo, GitHubContracts6.Repos.Issues.Events.Request.ListOwnerRepoQuery(perPage: perPage, page: page))
    }
}
