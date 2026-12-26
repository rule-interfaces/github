public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Project.View {
    public struct Items: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
        package let viewNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project.View {
    public var items: GitHub.Path.Orgs.Item.Project.View.Items { .init(contract: contract, org: org, projectNumber: projectNumber, viewNumber: viewNumber) }
}

extension GitHub.Path.Orgs.Item.Project.View.Items {
    public func list(
        fields: GitHubContracts3.Orgs.ProjectsV2.Views.Items.Request.ListQuery.FieldsValue? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.ProjectsV2ItemWithContent] {
        try await self.contract.orgs.projectsV2.views.items.list(
            org: self.org,
            projectNumber: self.projectNumber,
            viewNumber: self.viewNumber,
            GitHubContracts3.Orgs.ProjectsV2.Views.Items.Request.ListQuery(fields: fields, before: before, after: after, perPage: perPage)
        ).body
    }

    public func listReply(
        fields: GitHubContracts3.Orgs.ProjectsV2.Views.Items.Request.ListQuery.FieldsValue? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Views.Items.Reply.ListHeaders, [GitHub.ProjectsV2ItemWithContent]> {
        try await self.contract.orgs.projectsV2.views.items.list(
            org: self.org,
            projectNumber: self.projectNumber,
            viewNumber: self.viewNumber,
            GitHubContracts3.Orgs.ProjectsV2.Views.Items.Request.ListQuery(fields: fields, before: before, after: after, perPage: perPage)
        )
    }
}
