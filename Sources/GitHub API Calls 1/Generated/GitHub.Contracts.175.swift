public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Attestations {
    public struct DeleteRequest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public var deleteRequest: GitHub.Path.Orgs.Item.Attestations.DeleteRequest { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Attestations.DeleteRequest {
    public func create(_ request: GitHubContracts1.Orgs.Attestations.DeleteRequest.Request.CreateBody) async throws(GitHub.Failure) {
        try await self.contract.orgs.attestations.deleteRequest.create(org: self.org, request)
    }
}
