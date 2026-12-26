public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Project {
    public struct Items: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public var items: GitHub.Path.Orgs.Item.Project.Items { .init(contract: contract, org: org, projectNumber: projectNumber) }
}

extension GitHub.Path.Orgs.Item.Project.Items {
    public func list(
        q: Swift.String? = nil,
        fields: GitHubContracts3.Orgs.ProjectsV2.Items.Request.ListQuery.FieldsValue? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> [GitHub.ProjectsV2ItemWithContent] {
        try await self.contract.orgs.projectsV2.items.list(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.ListQuery(q: q, fields: fields, before: before, after: after, perPage: perPage)
        ).body
    }

    public func create(
        type: GitHubContracts3.Orgs.ProjectsV2.Items.Request.Create.TypeValue,
        id: Int64? = nil,
        owner: Swift.String? = nil,
        repo: Swift.String? = nil,
        number: Int64? = nil
    ) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple {
        try await self.contract.orgs.projectsV2.items.create(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.Create(type: type, id: id, owner: owner, repo: repo, number: number)
        )
    }

    public func listReply(
        q: Swift.String? = nil,
        fields: GitHubContracts3.Orgs.ProjectsV2.Items.Request.ListQuery.FieldsValue? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Items.Reply.ListHeaders, [GitHub.ProjectsV2ItemWithContent]> {
        try await self.contract.orgs.projectsV2.items.list(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Items.Request.ListQuery(q: q, fields: fields, before: before, after: after, perPage: perPage)
        )
    }
}
