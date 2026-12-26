public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item {
    public struct SubjectDigest: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public func subjectDigest(_ subjectDigest: Swift.String) -> GitHub.Path.Users.Item.SubjectDigest { .init(contract: contract, username: username, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Users.Item.SubjectDigest {
    public func get(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts10.Users.Attestations.Reply.GetReply {
        try await self.contract.users.attestations.get(
            username: self.username,
            subjectDigest: self.subjectDigest,
            GitHubContracts10.Users.Attestations.Request.GetQuery(perPage: perPage, before: before, after: after, predicateType: predicateType)
        ).body
    }

    public func getReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        predicateType: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts10.Users.Attestations.Reply.GetReply> {
        try await self.contract.users.attestations.get(
            username: self.username,
            subjectDigest: self.subjectDigest,
            GitHubContracts10.Users.Attestations.Request.GetQuery(perPage: perPage, before: before, after: after, predicateType: predicateType)
        )
    }
}
