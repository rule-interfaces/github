public import GitHub
import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var events: GitHub.Path.Events { .init(contract: contract) }
}

extension GitHub.Path.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.events.list(GitHubContracts9.Events.Request.ListQuery(perPage: perPage, page: page))
    }
}
