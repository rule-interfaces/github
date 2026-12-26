public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Attestations {
    public struct SubjectDigest: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Attestations {
    public func subjectDigest(_ subjectDigest: Swift.String) -> GitHub.Path.Orgs.Item.Attestations.SubjectDigest { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Orgs.Item.Attestations.SubjectDigest {
    public func delete() async throws(GitHub.Failure) { _ = try await self.contract.orgs.attestations.digest.delete(org: self.org, subjectDigest: self.subjectDigest) }

    public func deleteReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.attestations.digest.delete(org: self.org, subjectDigest: self.subjectDigest)
    }
}
