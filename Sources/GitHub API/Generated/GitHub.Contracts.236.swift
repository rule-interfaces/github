public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Users.Item.Space {
    public struct Collaborators: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Users.Item.Space {
    public var collaborators: GitHub.Path.Users.Item.Space.Collaborators { .init(contract: contract, username: username, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Users.Item.Space.Collaborators {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.Users.CopilotSpaces.Collaborators.Reply.Get {
        try await self.contract.users.copilotSpaces.collaborators.get(username: self.username, spaceNumber: self.spaceNumber)
    }

    public func create(
        actorType: GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Create.ActorType,
        actorIdentifier: Swift.String,
        role: GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Create.Role
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpaceCollaborator {
        try await self.contract.users.copilotSpaces.collaborators.create(
            username: self.username,
            spaceNumber: self.spaceNumber,
            GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Create(actorType: actorType, actorIdentifier: actorIdentifier, role: role)
        )
    }
}
