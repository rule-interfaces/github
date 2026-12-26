public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Users.Item.Space {
    public struct SpaceResource: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let spaceNumber: Int64
        package let spaceResourceId: Int64
    }
}

extension GitHub.Path.Users.Item.Space {
    public func spaceResource(_ spaceResourceId: Int64) -> GitHub.Path.Users.Item.Space.SpaceResource {
        .init(contract: contract, username: username, spaceNumber: spaceNumber, spaceResourceId: spaceResourceId)
    }
}

extension GitHub.Path.Users.Item.Space.SpaceResource {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.users.copilotSpaces.resources.get(username: self.username, spaceNumber: self.spaceNumber, spaceResourceId: self.spaceResourceId)
    }

    public func replace(metadata: JSON? = nil) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.users.copilotSpaces.resources.replace(
            username: self.username,
            spaceNumber: self.spaceNumber,
            spaceResourceId: self.spaceResourceId,
            GitHubContracts10.Users.CopilotSpaces.Resources.Request.Replace(metadata: metadata)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.users.copilotSpaces.resources.delete(username: self.username, spaceNumber: self.spaceNumber, spaceResourceId: self.spaceResourceId)
    }
}
