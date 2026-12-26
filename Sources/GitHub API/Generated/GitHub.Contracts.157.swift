public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.User {
    public struct Starred: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var starred: GitHub.Path.User.Starred { .init(contract: contract) }
}

extension GitHub.Path.User.Starred {
    public func list(
        sort: GitHubContracts10.User.Starred.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Starred.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Repository] {
        try await self.contract.user.starred.list(GitHubContracts10.User.Starred.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page)).body
    }

    public func timed(
        sort: GitHubContracts10.User.Starred.Request.TimedQuery.Sort? = nil,
        direction: GitHubContracts10.User.Starred.Request.TimedQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.StarredRepository] {
        try await self.contract.user.starred.timed(GitHubContracts10.User.Starred.Request.TimedQuery(sort: sort, direction: direction, perPage: perPage, page: page)).body
    }

    public func listReply(
        sort: GitHubContracts10.User.Starred.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.User.Starred.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Starred.Reply.ListHeaders, [GitHub.Repository]> {
        try await self.contract.user.starred.list(GitHubContracts10.User.Starred.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page))
    }

    public func timedReply(
        sort: GitHubContracts10.User.Starred.Request.TimedQuery.Sort? = nil,
        direction: GitHubContracts10.User.Starred.Request.TimedQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.User.Starred.Reply.TimedHeaders, [GitHub.StarredRepository]> {
        try await self.contract.user.starred.timed(GitHubContracts10.User.Starred.Request.TimedQuery(sort: sort, direction: direction, perPage: perPage, page: page))
    }
}
