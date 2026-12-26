public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Attestations {
    public struct BulkList: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public var bulkList: GitHub.Path.Orgs.Item.Attestations.BulkList { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Attestations.BulkList {
    public func create(
        _ query: GitHubContracts1.Orgs.Attestations.BulkList.Request.CreateQuery,
        _ request: GitHubContracts1.Orgs.Attestations.BulkList.Request.Create
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Attestations.BulkList.Reply.Create {
        try await self.contract.orgs.attestations.bulkList.create(org: self.org, query, request)
    }
}
