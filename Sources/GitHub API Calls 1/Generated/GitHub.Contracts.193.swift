public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Codespaces: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var codespaces: GitHub.Path.Orgs.Item.Codespaces { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Codespaces {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Codespaces.Reply.List {
        try await self.contract.orgs.codespaces.list(org: self.org, GitHubContracts2.Orgs.Codespaces.Request.ListQuery(perPage: perPage, page: page))
    }
}
