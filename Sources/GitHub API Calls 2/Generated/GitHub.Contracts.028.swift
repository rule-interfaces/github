public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Project {
    public struct Field: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
        package let fieldId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public func field(_ fieldId: Int64) -> GitHub.Path.Orgs.Item.Project.Field { .init(contract: contract, org: org, projectNumber: projectNumber, fieldId: fieldId) }
}

extension GitHub.Path.Orgs.Item.Project.Field {
    public func get() async throws(GitHub.Failure) -> GitHub.ProjectsV2Field {
        try await self.contract.orgs.projectsV2.fields.get(org: self.org, projectNumber: self.projectNumber, fieldId: self.fieldId).body
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Fields.Reply.GetHeaders, GitHub.ProjectsV2Field> {
        try await self.contract.orgs.projectsV2.fields.get(org: self.org, projectNumber: self.projectNumber, fieldId: self.fieldId)
    }
}
