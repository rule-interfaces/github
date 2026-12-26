public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Attestations {
    public struct SubjectDigest: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Users.Item.Attestations {
    public func subjectDigest(_ subjectDigest: Swift.String) -> GitHub.Path.Users.Item.Attestations.SubjectDigest { .init(contract: contract, username: username, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Users.Item.Attestations.SubjectDigest {
    public func delete() async throws(GitHub.Failure) { _ = try await self.contract.users.attestations.digest.delete(username: self.username, subjectDigest: self.subjectDigest) }

    public func deleteReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.users.attestations.digest.delete(username: self.username, subjectDigest: self.subjectDigest)
    }
}
