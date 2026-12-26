public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Orgs.Item.Space {
    public struct Resources: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Space {
    public var resources: GitHub.Path.Orgs.Item.Space.Resources { .init(contract: contract, org: org, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Orgs.Item.Space.Resources {
    public func get() async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CopilotSpaces.Resources.Reply.GetOrgSpaceNumber {
        try await self.contract.orgs.copilotSpaces.resources.get(org: self.org, spaceNumber: self.spaceNumber)
    }

    public func create(resourceType: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.ResourceType, metadata: JSON) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.orgs.copilotSpaces.resources.create(
            org: self.org,
            spaceNumber: self.spaceNumber,
            GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create(resourceType: resourceType, metadata: metadata)
        ).body
    }

    public func createReply(
        resourceType: GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create.ResourceType,
        metadata: JSON
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceResource> {
        try await self.contract.orgs.copilotSpaces.resources.create(
            org: self.org,
            spaceNumber: self.spaceNumber,
            GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Create(resourceType: resourceType, metadata: metadata)
        )
    }
}
