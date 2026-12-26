public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User {
    public struct IssueType: Sendable {
        package let contract: GitHubContracts.API
        package let issueTypeId: Int64
    }
}

extension GitHub.Path.User {
    public func issueType(_ issueTypeId: Int64) -> GitHub.Path.User.IssueType { .init(contract: contract, issueTypeId: issueTypeId) }
}

extension GitHub.Path.User.IssueType {
    public func replace(
        name: Swift.String,
        isEnabled: Bool,
        description: Swift.String? = nil,
        color: GitHubContracts10.User.IssueTypes.Request.Replace.Color? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueType? {
        try await self.contract.user.issueTypes.replace(
            issueTypeId: self.issueTypeId,
            GitHubContracts10.User.IssueTypes.Request.Replace(name: name, isEnabled: isEnabled, description: description, color: color)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.issueTypes.delete(issueTypeId: self.issueTypeId) }
}
