public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Project {
    public struct Item: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
        package let itemId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public func item(_ itemId: Int64) -> GitHub.Path.Orgs.Item.Project.Item { .init(contract: contract, org: org, projectNumber: projectNumber, itemId: itemId) }
}

extension GitHub.Path.Orgs.Item.Project.Item {
    public func get(fields: GitHubContracts3.Orgs.ProjectsV2.Items.Request.GetQuery.FieldsValue? = nil) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemWithContent {
        try await self.contract.orgs.projectsV2.items.get(
            org: self.org,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.GetQuery(fields: fields)
        ).body
    }

    public func update(fields: [GitHubContracts3.Orgs.ProjectsV2.Items.Request.Update.Fields]) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemWithContent {
        try await self.contract.orgs.projectsV2.items.update(
            org: self.org,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.Update(fields: fields)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.projectsV2.items.delete(org: self.org, projectNumber: self.projectNumber, itemId: self.itemId) }

    public func getReply(
        fields: GitHubContracts3.Orgs.ProjectsV2.Items.Request.GetQuery.FieldsValue? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Items.Reply.GetHeaders, GitHub.ProjectsV2ItemWithContent> {
        try await self.contract.orgs.projectsV2.items.get(
            org: self.org,
            projectNumber: self.projectNumber,
            itemId: self.itemId,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.GetQuery(fields: fields)
        )
    }
}
