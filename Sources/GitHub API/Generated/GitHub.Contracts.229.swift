public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Project {
    public struct Field: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
        package let fieldId: Int64
    }
}

extension GitHub.Path.Users.Item.Project {
    public func field(_ fieldId: Int64) -> GitHub.Path.Users.Item.Project.Field { .init(contract: contract, username: username, projectNumber: projectNumber, fieldId: fieldId) }
}

extension GitHub.Path.Users.Item.Project.Field {
    public func get() async throws(GitHub.Failure) -> GitHub.ProjectsV2Field {
        try await self.contract.users.projectsV2.fields.get(username: self.username, projectNumber: self.projectNumber, fieldId: self.fieldId).body
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Fields.Reply.GetHeaders, GitHub.ProjectsV2Field> {
        try await self.contract.users.projectsV2.fields.get(username: self.username, projectNumber: self.projectNumber, fieldId: self.fieldId)
    }
}
