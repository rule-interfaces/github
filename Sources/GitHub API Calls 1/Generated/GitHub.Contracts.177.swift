public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Attestations {
    public struct Repositories: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public var repositories: GitHub.Path.Orgs.Item.Attestations.Repositories { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Attestations.Repositories {
    public func list(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHubContracts1.Orgs.Attestations.Repositories.Reply.List] {
        try await self.contract.orgs.attestations.repositories.list(
            org: self.org,
            GitHubContracts1.Orgs.Attestations.Repositories.Request.ListQuery(perPage: perPage, before: before, after: after, predicateType: predicateType)
        )
    }
}
