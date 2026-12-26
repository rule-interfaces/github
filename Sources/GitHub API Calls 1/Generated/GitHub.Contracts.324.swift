public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item {
    public struct Space: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Orgs.Item {
    public func space(_ spaceNumber: Int64) -> GitHub.Path.Orgs.Item.Space { .init(contract: contract, org: org, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Orgs.Item.Space {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotSpace { try await self.contract.orgs.copilotSpaces.get(org: self.org, spaceNumber: self.spaceNumber) }

    public func replace(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        generalInstructions: Swift.String? = nil,
        baseRole: GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.BaseRole? = nil,
        resourcesAttributes: [GitHubContracts2.Orgs.CopilotSpaces.Request.Replace.ResourcesAttributes]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpace {
        try await self.contract.orgs.copilotSpaces.replace(
            org: self.org,
            spaceNumber: self.spaceNumber,
            GitHubContracts2.Orgs.CopilotSpaces.Request.Replace(
                name: name,
                description: description,
                generalInstructions: generalInstructions,
                baseRole: baseRole,
                resourcesAttributes: resourcesAttributes
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.copilotSpaces.delete(org: self.org, spaceNumber: self.spaceNumber) }
}
