public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item {
    public struct CopilotSpaces: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item {
    public var copilotSpaces: GitHub.Path.Orgs.Item.CopilotSpaces { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CopilotSpaces {
    public func get(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQuery {
        try await self.contract.orgs.copilotSpaces.get(org: self.org, GitHubContracts2.Orgs.CopilotSpaces.Request.GetOrgQuery(perPage: perPage, before: before, after: after)).body
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        generalInstructions: Swift.String? = nil,
        baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Create.BaseRole? = nil,
        resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Create.ResourcesAttributes]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpace {
        try await self.contract.orgs.copilotSpaces.create(
            org: self.org,
            GitHubContracts2.Orgs.CopilotSpaces.Request.Create(
                name: name,
                description: description,
                generalInstructions: generalInstructions,
                baseRole: baseRole,
                resourcesAttributes: resourcesAttributes
            )
        )
    }

    public func getReply(
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQueryHeaders, GitHubContracts2.Orgs.CopilotSpaces.Reply.GetOrgQuery> {
        try await self.contract.orgs.copilotSpaces.get(org: self.org, GitHubContracts2.Orgs.CopilotSpaces.Request.GetOrgQuery(perPage: perPage, before: before, after: after))
    }
}
