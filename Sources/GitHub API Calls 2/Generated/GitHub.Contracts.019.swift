public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct PatRequest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let patRequestId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func patRequest(_ patRequestId: Int64) -> GitHub.Path.Orgs.Item.PatRequest { .init(contract: contract, org: org, patRequestId: patRequestId) }
}

extension GitHub.Path.Orgs.Item.PatRequest {
    public func update(action: GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update.Action, reason: Swift.String? = nil) async throws(GitHub.Failure) {
        try await self.contract.orgs.personalAccessTokenRequests.update(
            org: self.org,
            patRequestId: self.patRequestId,
            GitHubContracts3.Orgs.PersonalAccessTokenRequests.Request.Update(action: action, reason: reason)
        )
    }
}
