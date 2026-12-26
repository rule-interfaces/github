public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.User {
    public struct IssueField: Sendable {
        package let contract: GitHubContracts.API
        package let issueFieldId: Int64
    }
}

extension GitHub.Path.User {
    public func issueField(_ issueFieldId: Int64) -> GitHub.Path.User.IssueField { .init(contract: contract, issueFieldId: issueFieldId) }
}

extension GitHub.Path.User.IssueField {
    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        visibility: GitHubContracts10.User.IssueFields.Request.Update.Visibility? = nil,
        options: [GitHubContracts10.User.IssueFields.Request.Update.Options]? = nil
    ) async throws(GitHub.Failure) -> GitHub.UserIssueField? {
        try await self.contract.user.issueFields.update(
            issueFieldId: self.issueFieldId,
            GitHubContracts10.User.IssueFields.Request.Update(name: name, description: description, visibility: visibility, options: options)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.user.issueFields.delete(issueFieldId: self.issueFieldId) }
}
