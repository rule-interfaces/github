public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Orgs.Item.Space {
    public struct SpaceResource: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let spaceNumber: Int64
        package let spaceResourceId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Space {
    public func spaceResource(_ spaceResourceId: Int64) -> GitHub.Path.Orgs.Item.Space.SpaceResource {
        .init(contract: contract, org: org, spaceNumber: spaceNumber, spaceResourceId: spaceResourceId)
    }
}

extension GitHub.Path.Orgs.Item.Space.SpaceResource {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.orgs.copilotSpaces.resources.get(org: self.org, spaceNumber: self.spaceNumber, spaceResourceId: self.spaceResourceId)
    }

    public func replace(metadata: JSON? = nil) async throws(GitHub.Failure) -> GitHub.CopilotSpaceResource {
        try await self.contract.orgs.copilotSpaces.resources.replace(
            org: self.org,
            spaceNumber: self.spaceNumber,
            spaceResourceId: self.spaceResourceId,
            GitHubContracts2.Orgs.CopilotSpaces.Resources.Request.Replace(metadata: metadata)
        )
    }

    public func delete() async throws(GitHub.Failure) {
        try await self.contract.orgs.copilotSpaces.resources.delete(org: self.org, spaceNumber: self.spaceNumber, spaceResourceId: self.spaceResourceId)
    }
}
