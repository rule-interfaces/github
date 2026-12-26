public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct Attestation: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let attestationId: Int64
    }
}

extension GitHub.Path.Users.Item {
    public func attestation(_ attestationId: Int64) -> GitHub.Path.Users.Item.Attestation { .init(contract: contract, username: username, attestationId: attestationId) }
}

extension GitHub.Path.Users.Item.Attestation {
    public func delete() async throws(GitHub.Failure) { _ = try await self.contract.users.attestations.delete(username: self.username, attestationId: self.attestationId) }

    public func deleteReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.users.attestations.delete(username: self.username, attestationId: self.attestationId)
    }
}
