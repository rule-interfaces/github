public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct IssueType: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let issueTypeId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func issueType(_ issueTypeId: Int64) -> GitHub.Path.Orgs.Item.IssueType { .init(contract: contract, org: org, issueTypeId: issueTypeId) }
}

extension GitHub.Path.Orgs.Item.IssueType {
    public func replace(
        name: Swift.String,
        isEnabled: Bool,
        description: Swift.String? = nil,
        color: GitHubContracts2.Orgs.IssueTypes.Request.Replace.Color? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueType? {
        try await self.contract.orgs.issueTypes.replace(
            org: self.org,
            issueTypeId: self.issueTypeId,
            GitHubContracts2.Orgs.IssueTypes.Request.Replace(name: name, isEnabled: isEnabled, description: description, color: color)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.issueTypes.delete(org: self.org, issueTypeId: self.issueTypeId) }
}
