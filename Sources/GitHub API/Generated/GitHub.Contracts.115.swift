public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Labels: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var labels: GitHub.Path.Search.Labels { .init(contract: contract) }
}

extension GitHub.Path.Search.Labels {
    public func list(
        repositoryId: Int64,
        q: Swift.String,
        sort: GitHubContracts9.Search.Labels.Request.ListQuery.Sort? = nil,
        order: GitHubContracts9.Search.Labels.Request.ListQuery.Order? = nil,
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts9.Search.Labels.Reply.List {
        try await self.contract.search.labels.list(GitHubContracts9.Search.Labels.Request.ListQuery(repositoryId: repositoryId, q: q, sort: sort, order: order, perPage: perPage, page: page))
    }
}
