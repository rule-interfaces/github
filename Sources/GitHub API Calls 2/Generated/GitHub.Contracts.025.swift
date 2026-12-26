public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Project {
    public struct Fields: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Project {
    public var fields: GitHub.Path.Orgs.Item.Project.Fields { .init(contract: contract, org: org, projectNumber: projectNumber) }
}

extension GitHub.Path.Orgs.Item.Project.Fields {
    public func list(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.ProjectsV2Field] {
        try await self.contract.orgs.projectsV2.fields.list(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Fields.Request.ListQuery(perPage: perPage, before: before, after: after)
        ).body
    }

    public func create(_ request: GitHubContracts3.Orgs.ProjectsV2.Fields.Request.CreateBody) async throws(GitHub.Failure) -> GitHub.ProjectsV2Field {
        try await self.contract.orgs.projectsV2.fields.create(org: self.org, projectNumber: self.projectNumber, request)
    }

    public func listReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Fields.Reply.ListHeaders, [GitHub.ProjectsV2Field]> {
        try await self.contract.orgs.projectsV2.fields.list(
            org: self.org,
            projectNumber: self.projectNumber,
            GitHubContracts3.Orgs.ProjectsV2.Fields.Request.ListQuery(perPage: perPage, before: before, after: after)
        )
    }
}
