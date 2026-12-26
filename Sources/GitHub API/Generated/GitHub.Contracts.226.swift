public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Project {
    public struct Fields: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Users.Item.Project {
    public var fields: GitHub.Path.Users.Item.Project.Fields { .init(contract: contract, username: username, projectNumber: projectNumber) }
}

extension GitHub.Path.Users.Item.Project.Fields {
    public func list(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.ProjectsV2Field] {
        try await self.contract.users.projectsV2.fields.list(
            username: self.username,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Fields.Request.ListQuery(perPage: perPage, before: before, after: after)
        ).body
    }

    public func create(_ request: GitHubContracts10.Users.ProjectsV2.Fields.Request.CreateBody) async throws(GitHub.Failure) -> GitHub.ProjectsV2Field {
        try await self.contract.users.projectsV2.fields.create(username: self.username, projectNumber: self.projectNumber, request)
    }

    public func listReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Fields.Reply.ListHeaders, [GitHub.ProjectsV2Field]> {
        try await self.contract.users.projectsV2.fields.list(
            username: self.username,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Fields.Request.ListQuery(perPage: perPage, before: before, after: after)
        )
    }
}
