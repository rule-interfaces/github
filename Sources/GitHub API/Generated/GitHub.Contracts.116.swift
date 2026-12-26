public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var repositories: GitHub.Path.Search.Repositories { .init(contract: contract) }
}

extension GitHub.Path.Search.Repositories {
    public func list(
        q: Swift.String,
        sort: GitHubContracts9.Search.Repositories.Request.ListQuery.Sort? = nil,
        order: GitHubContracts9.Search.Repositories.Request.ListQuery.Order? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Search.Repositories.Reply.List {
        try await self.contract.search.repositories.list(GitHubContracts9.Search.Repositories.Request.ListQuery(q: q, sort: sort, order: order, perPage: perPage, page: page))
    }
}
