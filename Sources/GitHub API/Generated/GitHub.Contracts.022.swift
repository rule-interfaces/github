public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_5
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Repos.Item.CheckSuite {
    public struct CheckRuns: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let checkSuiteId: Int64
    }
}

extension GitHub.Path.Repos.Item.CheckSuite {
    public var checkRuns: GitHub.Path.Repos.Item.CheckSuite.CheckRuns { .init(contract: contract, owner: owner, repo: repo, checkSuiteId: checkSuiteId) }
}

extension GitHub.Path.Repos.Item.CheckSuite.CheckRuns {
    public func list(
        checkName: Swift.String? = nil,
        status: GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery.Status? = nil,
        filter: GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.CheckSuites.CheckRuns.Reply.List {
        try await self.contract.repos.checkSuites.checkRuns.list(
            owner: self.owner,
            repo: self.repo,
            checkSuiteId: self.checkSuiteId,
            GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery(checkName: checkName, status: status, filter: filter, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        checkName: Swift.String? = nil,
        status: GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery.Status? = nil,
        filter: GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery.Filter? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.CheckSuites.CheckRuns.Reply.ListHeaders, GitHubContracts5.Repos.CheckSuites.CheckRuns.Reply.List> {
        try await self.contract.repos.checkSuites.checkRuns.list(
            owner: self.owner,
            repo: self.repo,
            checkSuiteId: self.checkSuiteId,
            GitHubContracts5.Repos.CheckSuites.CheckRuns.Request.ListQuery(checkName: checkName, status: status, filter: filter, perPage: perPage, page: page)
        )
    }
}
