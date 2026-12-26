public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Users.Item {
    public struct Space: Sendable {
        package let contract: GitHubContracts.API
        package let username: Swift.String
        package let spaceNumber: Int64
    }
}

extension GitHub.Path.Users.Item {
    public func space(_ spaceNumber: Int64) -> GitHub.Path.Users.Item.Space { .init(contract: contract, username: username, spaceNumber: spaceNumber) }
}

extension GitHub.Path.Users.Item.Space {
    public func get() async throws(GitHub.Failure) -> GitHub.CopilotSpace { try await self.contract.users.copilotSpaces.get(username: self.username, spaceNumber: self.spaceNumber) }

    public func replace(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        generalInstructions: Swift.String? = nil,
        baseRole: GitHubContracts10.Users.CopilotSpaces.Request.Replace.BaseRole? = nil,
        resourcesAttributes: [GitHubContracts10.Users.CopilotSpaces.Request.Replace.ResourcesAttributes]? = nil
    ) async throws(GitHub.Failure) -> GitHub.CopilotSpace {
        try await self.contract.users.copilotSpaces.replace(
            username: self.username,
            spaceNumber: self.spaceNumber,
            GitHubContracts10.Users.CopilotSpaces.Request.Replace(
                name: name,
                description: description,
                generalInstructions: generalInstructions,
                baseRole: baseRole,
                resourcesAttributes: resourcesAttributes
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.users.copilotSpaces.delete(username: self.username, spaceNumber: self.spaceNumber) }
}
