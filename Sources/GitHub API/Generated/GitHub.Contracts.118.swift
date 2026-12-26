public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Users: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var users: GitHub.Path.Search.Users { .init(contract: contract) }
}

extension GitHub.Path.Search.Users {
    public func list(
        q: Swift.String,
        sort: GitHubContracts9.Search.Users.Request.ListQuery.Sort? = nil,
        order: GitHubContracts9.Search.Users.Request.ListQuery.Order? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Search.Users.Reply.List {
        try await self.contract.search.users.list(GitHubContracts9.Search.Users.Request.ListQuery(q: q, sort: sort, order: order, perPage: perPage, page: page))
    }
}
