public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Events: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var events: GitHub.Path.Orgs.Item.Events { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Events {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.Event] {
        try await self.contract.orgs.events.list(org: self.org, GitHubContracts2.Orgs.Events.Request.ListQuery(perPage: perPage, page: page))
    }
}
