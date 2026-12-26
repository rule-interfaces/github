public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension GitHub.Path.User {
    public struct Issues: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var issues: GitHub.Path.User.Issues { .init(contract: contract) }
}

extension GitHub.Path.User.Issues {
    public func list(
        filter: GitHubContracts10.User.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts10.User.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts10.User.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Issue] {
        try await self.contract.user.issues.list(
            GitHubContracts10.User.Issues.Request.ListQuery(filter: filter, state: state, labels: labels, sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        filter: GitHubContracts10.User.Issues.Request.ListQuery.Filter? = nil,
        state: GitHubContracts10.User.Issues.Request.ListQuery.State? = nil,
        labels: Swift.String? = nil,
        sort: GitHubContracts10.User.Issues.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Issues.Request.ListQuery.Direction? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Issues.Reply.ListHeaders, [GitHub.Issue]> {
        try await self.contract.user.issues.list(
            GitHubContracts10.User.Issues.Request.ListQuery(filter: filter, state: state, labels: labels, sort: sort, direction: direction, since: since, perPage: perPage, page: page)
        )
    }
}
