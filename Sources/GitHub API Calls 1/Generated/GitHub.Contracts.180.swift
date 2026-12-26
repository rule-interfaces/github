public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Blocks: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var blocks: GitHub.Path.Orgs.Item.Blocks { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Blocks {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.SimpleUser] {
        try await self.contract.orgs.blocks.list(org: self.org, GitHubContracts1.Orgs.Blocks.Request.ListQuery(perPage: perPage, page: page))
    }
}
