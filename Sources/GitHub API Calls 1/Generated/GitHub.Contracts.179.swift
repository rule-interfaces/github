public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Attestations {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public func callAsFunction(_ subjectDigest: Swift.String) -> GitHub.Path.Orgs.Item.Attestations.Item { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Orgs.Item.Attestations.Item {
    public func get(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Attestations.Reply.Get {
        try await self.contract.orgs.attestations.get(
            org: self.org,
            subjectDigest: self.subjectDigest,
            GitHubContracts1.Orgs.Attestations.Request.GetQuery(perPage: perPage, before: before, after: after, predicateType: predicateType)
        )
    }
}
