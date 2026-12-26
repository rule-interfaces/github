public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.Commits.Item {
    public struct CheckRuns: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let ref: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Commits.Item {
    public var checkRuns: GitHub.Path.Repos.Item.Commits.Item.CheckRuns { .init(contract: contract, owner: owner, repo: repo, ref: ref) }
}

extension GitHub.Path.Repos.Item.Commits.Item.CheckRuns {
    public func list(
        checkName: Swift.String? = nil,
        status: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Status? = nil,
        filter: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        appId: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Commits.CheckRuns.Reply.List {
        try await self.contract.repos.commits.checkRuns.list(
            owner: self.owner,
            repo: self.repo,
            ref: self.ref,
            GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery(checkName: checkName, status: status, filter: filter, perPage: perPage, page: page, appId: appId)
        ).body
    }

    public func listReply(
        checkName: Swift.String? = nil,
        status: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Status? = nil,
        filter: GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        appId: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.Commits.CheckRuns.Reply.ListHeaders, GitHubContracts5.Repos.Commits.CheckRuns.Reply.List> {
        try await self.contract.repos.commits.checkRuns.list(
            owner: self.owner,
            repo: self.repo,
            ref: self.ref,
            GitHubContracts5.Repos.Commits.CheckRuns.Request.ListQuery(checkName: checkName, status: status, filter: filter, perPage: perPage, page: page, appId: appId)
        )
    }
}
