public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.Space {
    public struct Collaborators: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item.Space {
    public var collaborators: GitHub.Path.Orgs.Item.Space.Collaborators { .init(contract: contract, org: org, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Orgs.Item.Space.Collaborators {
    public func get() async throws(GitHub.Failure) -> GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Reply.Get {
        try await self.contract.orgs.copilotSpaces.collaborators.get(org: self.org, spaceNumber: self.spaceNumber)
    }

    public func create(
        actorType: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.ActorType,
        actorIdentifier: Swift.String,
        role: GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create.Role
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpaceCollaborator {
        try await self.contract.orgs.copilotSpaces.collaborators.create(
            org: self.org,
            spaceNumber: self.spaceNumber,
            GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Request.Create(actorType: actorType, actorIdentifier: actorIdentifier, role: role)
        )
    }
}
