public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Search {
    public struct Topics: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.Search {
    public var topics: GitHub.Path.Search.Topics { .init(contract: contract) }
}

extension GitHub.Path.Search.Topics {
    public func list(q: Swift.String, perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts9.Search.Topics.Reply.List {
        try await self.contract.search.topics.list(GitHubContracts9.Search.Topics.Request.ListQuery(q: q, perPage: perPage, page: page))
    }
}
