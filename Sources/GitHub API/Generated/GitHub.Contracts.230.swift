public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Project {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let projectNumber: Int64
        package let itemId: Int64
    }
}

extension GitHub.Path.Users.Item.Project {
    public func item(_ itemId: Int64) -> GitHub.Path.Users.Item.Project.Item { .init(contract: contract, username: username, projectNumber: projectNumber, itemId: itemId) }
}

extension GitHub.Path.Users.Item.Project.Item {
    public func get(fields: GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.FieldsValue? = nil) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemWithContent {
        try await self.contract.users.projectsV2.items.get(
            username: self.username,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery(fields: fields)
        ).body
    }

    public func update(fields: [GitHubContracts10.Users.ProjectsV2.Items.Request.Update.Fields]) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemWithContent {
        try await self.contract.users.projectsV2.items.update(
            username: self.username,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts10.Users.ProjectsV2.Items.Request.Update(fields: fields)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.users.projectsV2.items.delete(username: self.username, projectNumber: self.projectNumber, itemId: self.itemId) }

    public func getReply(
        fields: GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery.FieldsValue? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts10.Users.ProjectsV2.Items.Reply.GetHeaders, GitHub.ProjectsV2ItemWithContent> {
        try await self.contract.users.projectsV2.items.get(
            username: self.username,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts10.Users.ProjectsV2.Items.Request.GetQuery(fields: fields)
        )
    }
}
