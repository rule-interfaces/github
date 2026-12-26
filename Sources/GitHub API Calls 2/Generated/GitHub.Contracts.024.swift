public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct Project: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let projectNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func project(_ projectNumber: Int64) -> GitHub.Path.Orgs.Item.Project { .init(contract: contract, org: org, projectNumber: projectNumber) }
}

extension GitHub.Path.Orgs.Item.Project {
    public func get() async throws(GitHub.Failure) -> GitHub.ProjectsV2 { try await self.contract.orgs.projectsV2.get(org: self.org, projectNumber: self.projectNumber).body }

    public func drafts(title: Swift.String, body: Swift.String? = nil) async throws(GitHub.Failure) -> GitHub.ProjectsV2ItemSimple {
        try await self.contract.orgs.projectsV2.drafts(org: self.org, projectNumber: self.projectNumber, GitHubContracts3.Orgs.ProjectsV2.Request.Drafts(title: title, body: body))
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.ProjectsV2.Reply.GetHeaders, GitHub.ProjectsV2> {
        try await self.contract.orgs.projectsV2.get(org: self.org, projectNumber: self.projectNumber)
    }
}
