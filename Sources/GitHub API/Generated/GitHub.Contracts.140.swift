public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.User {
    public struct IssueFields: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var issueFields: GitHub.Path.User.IssueFields { .init(contract: contract) }
}

extension GitHub.Path.User.IssueFields {
    public func list() async throws(GitHub.Failure) -> [GitHub.UserIssueField?] { try await self.contract.user.issueFields.list() }

    public func create(
        name: Swift.String,
        dataType: GitHubContracts10.User.IssueFields.Request.Create.DataType,
        description: Swift.String? = nil,
        visibility: GitHubContracts10.User.IssueFields.Request.Create.Visibility? = nil,
        options: [GitHubContracts10.User.IssueFields.Request.Create.Options]? = nil
    ) async throws(GitHub.Failure) -> GitHub.UserIssueField? {
        try await self.contract.user.issueFields.create(
            GitHubContracts10.User.IssueFields.Request.Create(name: name, dataType: dataType, description: description, visibility: visibility, options: options)
        )
    }
}
