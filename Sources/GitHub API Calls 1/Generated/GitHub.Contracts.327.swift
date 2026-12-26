public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Space {
    public struct ActorIdentifier: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let spaceNumber: Int64
        package let actorType: Swift.String
        package let actorIdentifier: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Space {
    public func actorIdentifier(_ actorType: Swift.String, _ actorIdentifier: Swift.String) -> GitHub.Path.Orgs.Item.Space.ActorIdentifier {
        .init(contract: contract, org: org, spaceNumber: spaceNumber, actorType: actorType, actorIdentifier: actorIdentifier)
    }
}

extension GitHub.Path.Orgs.Item.Space.ActorIdentifier {
    public func replace(role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.Role) async throws(GitHub.Failure) -> GitHub.CopilotSpaceCollaborator? {
        try await self.contract.orgs.copilotSpaces.collaborators.replace(
            org: self.org,
            spaceNumber: self.spaceNumber,
            actorType: self.actorType,
            actorIdentifier: self.actorIdentifier,
            GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace(role: role)
        ).body
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.orgs.copilotSpaces.collaborators.delete(org: self.org, spaceNumber: self.spaceNumber, actorType: self.actorType, actorIdentifier: self.actorIdentifier)
    }

    public func replaceReply(
        role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace.Role
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CopilotSpaceCollaborator?> {
        try await self.contract.orgs.copilotSpaces.collaborators.replace(
            org: self.org,
            spaceNumber: self.spaceNumber,
            actorType: self.actorType,
            actorIdentifier: self.actorIdentifier,
            GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Replace(role: role)
        )
    }
}
