public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item {
    public struct Hovercard: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
    }
}

extension GitHub.Path.Users.Item {
    public var hovercard: GitHub.Path.Users.Item.Hovercard { .init(contract: contract, username: username) }
}

extension GitHub.Path.Users.Item.Hovercard {
    public func get(subjectType: GitHubContracts10.Users.Hovercard.Request.GetQuery.SubjectType? = nil, subjectId: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.Hovercard {
        try await self.contract.users.hovercard.get(username: self.username, GitHubContracts10.Users.Hovercard.Request.GetQuery(subjectType: subjectType, subjectId: subjectId))
    }
}
