public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct ProjectsV2: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var projectsV2: GitHub.Path.Orgs.Item.ProjectsV2 { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.ProjectsV2 {
    public func list(q: Swift.String? = nil, before: Swift.String? = nil, after: Swift.String? = nil, perPage: Int64? = nil) async throws(GitHub.Failure) -> [GitHub.ProjectsV2] {
        try await self.contract.orgs.projectsV2.list(org: self.org, GitHubContracts3.Orgs.ProjectsV2.Request.ListQuery(q: q, before: before, after: after, perPage: perPage)).body
    }

    public func listReply(
        q: Swift.String? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil,
        perPage: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Reply.ListHeaders, [GitHub.ProjectsV2]> {
        try await self.contract.orgs.projectsV2.list(org: self.org, GitHubContracts3.Orgs.ProjectsV2.Request.ListQuery(q: q, before: before, after: after, perPage: perPage))
    }
}
