public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Users.Item.Space {
    public struct Resources: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Users.Item.Space {
    public var resources: GitHub.Path.Users.Item.Space.Resources { .init(contract: contract, username: username, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Users.Item.Space.Resources {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.Users.CopilotSpaces.Resources.Reply.GetUsernameSpaceNumber {
        try await self.contract.users.copilotSpaces.resources.get(username: self.username, spaceNumber: self.spaceNumber)
    }

    public func create(resourceType: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.ResourceType, metadata: JSON) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.users.copilotSpaces.resources.create(
            username: self.username,
            spaceNumber: self.spaceNumber,
            GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create(resourceType: resourceType, metadata: metadata)
        ).body
    }

    public func createReply(
        resourceType: GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create.ResourceType,
        metadata: JSON
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceResource> {
        try await self.contract.users.copilotSpaces.resources.create(
            username: self.username,
            spaceNumber: self.spaceNumber,
            GitHubContracts10.Users.CopilotSpaces.Resources.Request.Create(resourceType: resourceType, metadata: metadata)
        )
    }
}
