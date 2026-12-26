public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct IssueField: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let issueFieldId: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func issueField(_ issueFieldId: Int64) -> GitHub.Path.Orgs.Item.IssueField { .init(contract: contract, org: org, issueFieldId: issueFieldId) }
}

extension GitHub.Path.Orgs.Item.IssueField {
    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        visibility: GitHubContracts2.Orgs.IssueFields.Request.Update.Visibility? = nil,
        options: [GitHubContracts2.Orgs.IssueFields.Request.Update.Options]? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueField? {
        try await self.contract.orgs.issueFields.update(
            org: self.org,
            issueFieldId: self.issueFieldId,
            GitHubContracts2.Orgs.IssueFields.Request.Update(name: name, description: description, visibility: visibility, options: options)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.issueFields.delete(org: self.org, issueFieldId: self.issueFieldId) }
}
