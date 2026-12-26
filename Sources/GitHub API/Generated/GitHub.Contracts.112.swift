public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Code: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var code: GitHub.Path.Search.Code { .init(contract: contract) }
}

extension GitHub.Path.Search.Code {
    public func list(
        q: Swift.String,
        sort: Swift.String? = nil,
        order: GitHubContracts9.Search.Code.Request.ListQuery.Order? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Search.Code.Reply.List {
        try await self.contract.search.code.list(GitHubContracts9.Search.Code.Request.ListQuery(q: q, sort: sort, order: order, perPage: perPage, page: page))
    }
}
