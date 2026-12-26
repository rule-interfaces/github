public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_3
public import GitHub_Types

extension GitHub.Path.Orgs.Item {
    public struct Pat: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let patId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func pat(_ patId: Int64) -> GitHub.Path.Orgs.Item.Pat { .init(contract: contract, org: org, patId: patId) }
}

extension GitHub.Path.Orgs.Item.Pat {
    public func update() async throws(GitHub.Failure) {
        try await self.contract.orgs.personalAccessTokens.update(org: self.org, patId: self.patId, GitHubContracts3.Orgs.PersonalAccessTokens.Request.Update())
    }
}
