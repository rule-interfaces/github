public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Attestation: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let attestationId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func attestation(_ attestationId: Int64) -> GitHub.Path.Orgs.Item.Attestation { .init(contract: contract, org: org, attestationId: attestationId) }
}

extension GitHub.Path.Orgs.Item.Attestation {
    public func delete() async throws(GitHub.Failure) { _ = try await self.contract.orgs.attestations.delete(org: self.org, attestationId: self.attestationId) }

    public func deleteReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.orgs.attestations.delete(org: self.org, attestationId: self.attestationId)
    }
}
