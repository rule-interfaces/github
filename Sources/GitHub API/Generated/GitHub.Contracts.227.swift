public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Project {
    public struct Items: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Users.Item.Project {
    public var items: GitHub.Path.Users.Item.Project.Items { .init(contract: contract, username: username, projectNumber: projectNumber) }
}

extension GitHub.Path.Users.Item.Project.Items {
    public func list(
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil,
        q: Swift.String? = nil,
        fields: GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.FieldsValue? = nil
    ) async throws(GitHub.Failure) -> [GitHub.ProjectsV2ItemWithContent] {
        try await self.contract.users.projectsV2.items.list(
            username: self.username,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery(before: before, after: after, perPage: perPage, q: q, fields: fields)
        ).body
    }

    public func create(
        type: GitHubContracts10.Users.ProjectsV2.Items.Request.Create.TypeValue,
        id: Int64? = nil,
        owner: Swift.String? = nil,
        repo: Swift.String? = nil,
        number: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple {
        try await self.contract.users.projectsV2.items.create(
            username: self.username,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Items.Request.Create(type: type, id: id, owner: owner, repo: repo, number: number)
        )
    }

    public func listReply(
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil,
        q: Swift.String? = nil,
        fields: GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery.FieldsValue? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Items.Reply.ListHeaders, [GitHub.ProjectsV2ItemWithContent]> {
        try await self.contract.users.projectsV2.items.list(
            username: self.username,
            projectNumber: self.projectNumber,
            GitHubContracts10.Users.ProjectsV2.Items.Request.ListQuery(before: before, after: after, perPage: perPage, q: q, fields: fields)
        )
    }
}
