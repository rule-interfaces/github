public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Users.Item.Space {
    public struct ActorIdentifier: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let spaceNumber: Int64
        package let actorType: Swift.String
        package let actorIdentifier: Swift.String
    }
}

extension GitHub.Path.Users.Item.Space {
    public func actorIdentifier(_ actorType: Swift.String, _ actorIdentifier: Swift.String) -> GitHub.Path.Users.Item.Space.ActorIdentifier {
        .init(contract: contract, username: username, spaceNumber: spaceNumber, actorType: actorType, actorIdentifier: actorIdentifier)
    }
}

extension GitHub.Path.Users.Item.Space.ActorIdentifier {
    public func replace(role: GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Replace.Role) async throws(GitHub.Failure) -> GitHub.CopilotSpaceCollaborator? {
        try await self.contract.users.copilotSpaces.collaborators.replace(
            username: self.username,
            spaceNumber: self.spaceNumber,
            actorType: self.actorType,
            actorIdentifier: self.actorIdentifier,
            GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Replace(role: role)
        ).body
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.users.copilotSpaces.collaborators.delete(username: self.username, spaceNumber: self.spaceNumber, actorType: self.actorType, actorIdentifier: self.actorIdentifier)
    }

    public func replaceReply(
        role: GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Replace.Role
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceCollaborator?> {
        try await self.contract.users.copilotSpaces.collaborators.replace(
            username: self.username,
            spaceNumber: self.spaceNumber,
            actorType: self.actorType,
            actorIdentifier: self.actorIdentifier,
            GitHubContracts10.Users.CopilotSpaces.Collaborators.Request.Replace(role: role)
        )
    }
}
