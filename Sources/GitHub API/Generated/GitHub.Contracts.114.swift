public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Issues: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var issues: GitHub.Path.Search.Issues { .init(contract: contract) }
}

extension GitHub.Path.Search.Issues {
    public func list(
        q: Swift.String,
        sort: GitHubContracts9.Search.Issues.Request.ListQuery.Sort? = nil,
        order: GitHubContracts9.Search.Issues.Request.ListQuery.Order? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil,
        advancedSearch: Swift.String? = nil,
        searchType: GitHubContracts9.Search.Issues.Request.ListQuery.SearchType? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Search.Issues.Reply.List {
        try await self.contract.search.issues.list(
            GitHubContracts9.Search.Issues.Request.ListQuery(q: q, sort: sort, order: order, perPage: perPage, page: page, advancedSearch: advancedSearch, searchType: searchType)
        )
    }
}
