public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_4
public import GitHub_Types

extension GitHub.Path.Repos.Item {
    public struct SubjectDigest: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Repos.Item {
    public func subjectDigest(_ subjectDigest: Swift.String) -> GitHub.Path.Repos.Item.SubjectDigest { .init(contract: contract, owner: owner, repo: repo, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Repos.Item.SubjectDigest {
    public func get(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Attestations.Reply.Get {
        try await self.contract.repos.attestations.get(
            owner: self.owner,
            repo: self.repo,
            subjectDigest: self.subjectDigest,
            GitHubContracts4.Repos.Attestations.Request.GetQuery(perPage: perPage, before: before, after: after, predicateType: predicateType)
        )
    }
}
