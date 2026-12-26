public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item {
    public struct IssueFields: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var issueFields: GitHub.Path.Orgs.Item.IssueFields { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.IssueFields {
    public func list() async throws(GitHub.Failure) -> [GitHub.IssueField?] { try await self.contract.orgs.issueFields.list(org: self.org) }

    public func create(
        name: Swift.String,
        dataType: GitHubContracts2.Orgs.IssueFields.Request.Create.DataType,
        description: Swift.String? = nil,
        visibility: GitHubContracts2.Orgs.IssueFields.Request.Create.Visibility? = nil,
        options: [GitHubContracts2.Orgs.IssueFields.Request.Create.Options]? = nil
    ) async throws(GitHub.Failure) -> GitHub.IssueField? {
        try await self.contract.orgs.issueFields.create(
            org: self.org,
            GitHubContracts2.Orgs.IssueFields.Request.Create(name: name, dataType: dataType, description: description, visibility: visibility, options: options)
        )
    }
}
