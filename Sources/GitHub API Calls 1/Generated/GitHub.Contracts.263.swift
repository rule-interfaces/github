public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct IssueTypes: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var issueTypes: GitHub.Path.Orgs.Item.IssueTypes { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.IssueTypes {
    public func list() async throws(GitHub.Failure) -> [GitHub.IssueType?] { try await self.contract.orgs.issueTypes.list(org: self.org) }

    public func create(
        name: Swift.String,
        isEnabled: Bool,
        description: Swift.String? = nil,
        color: GitHubContracts2.Orgs.IssueTypes.Request.Create.Color? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueType? {
        try await self.contract.orgs.issueTypes.create(org: self.org, GitHubContracts2.Orgs.IssueTypes.Request.Create(name: name, isEnabled: isEnabled, description: description, color: color))
    }
}
