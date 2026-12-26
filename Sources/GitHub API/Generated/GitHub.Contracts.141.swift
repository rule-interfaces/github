public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User {
    public struct IssueTypes: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User {
    public var issueTypes: GitHub.Path.User.IssueTypes { .init(contract: contract) }
}

extension GitHub.Path.User.IssueTypes {
    public func list() async throws(GitHub.Failure) -> [GitHub.IssueType?] { try await self.contract.user.issueTypes.list() }

    public func create(
        name: Swift.String,
        isEnabled: Bool,
        description: Swift.String? = nil,
        color: GitHubContracts10.User.IssueTypes.Request.Create.Color? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueType? {
        try await self.contract.user.issueTypes.create(GitHubContracts10.User.IssueTypes.Request.Create(name: name, isEnabled: isEnabled, description: description, color: color))
    }
}
