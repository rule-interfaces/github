public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Repos: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var repos: GitHub.Path.Users.Item.Repos { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Repos {
    public func list(
        type: GitHubContracts10.Users.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts10.Users.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.MinimalRepository] {
        try await self.contract.users.repos.list(
            username: self.username,
            GitHubContracts10.Users.Repos.Request.ListQuery(type: type, sort: sort, direction: direction, perPage: perPage, page: page)
        ).body
    }

    public func listReply(
        type: GitHubContracts10.Users.Repos.Request.ListQuery.TypeValue? = nil,
        sort: GitHubContracts10.Users.Repos.Request.ListQuery.Sort? = nil,
        direction: GitHubContracts10.Users.Repos.Request.ListQuery.Direction? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.Repos.Reply.ListHeaders, [GitHub.MinimalRepository]> {
        try await self.contract.users.repos.list(username: self.username, GitHubContracts10.Users.Repos.Request.ListQuery(type: type, sort: sort, direction: direction, perPage: perPage, page: page))
    }
}
