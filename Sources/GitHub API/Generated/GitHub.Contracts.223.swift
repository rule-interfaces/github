public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Starred: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var starred: GitHub.Path.Users.Item.Starred { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Starred {
    public func list(
        sort: GitHubContracts10.Users.Starred.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Starred.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.Repository] {
        try await self.contract.users.starred.list(username: self.username, GitHubContracts10.Users.Starred.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page)).body
    }

    public func timed(
        sort: GitHubContracts10.Users.Starred.Request.TimedQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Starred.Request.TimedQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.StarredRepository] {
        try await self.contract.users.starred.timed(username: self.username, GitHubContracts10.Users.Starred.Request.TimedQuery(sort: sort, direction: direction, perPage: perPage, page: page)).body
    }

    public func listReply(
        sort: GitHubContracts10.Users.Starred.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Starred.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Starred.Reply.ListHeaders, [GitHub.Repository]> {
        try await self.contract.users.starred.list(username: self.username, GitHubContracts10.Users.Starred.Request.ListQuery(sort: sort, direction: direction, perPage: perPage, page: page))
    }

    public func timedReply(
        sort: GitHubContracts10.Users.Starred.Request.TimedQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Starred.Request.TimedQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Starred.Reply.TimedHeaders, [GitHub.StarredRepository]> {
        try await self.contract.users.starred.timed(username: self.username, GitHubContracts10.Users.Starred.Request.TimedQuery(sort: sort, direction: direction, perPage: perPage, page: page))
    }
}
