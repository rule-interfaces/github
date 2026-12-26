public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types

extension GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud {
    public struct Organizations: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud {
    public var organizations: GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud.Organizations { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.Copilot.Policies.CopilotInTheCloud.Organizations {
    public func create(
        organizations: [Swift.String]? = nil,
        customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create.CustomProperties]? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.enterprises.copilot.policies.copilotInTheCloud.organizations.create(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Create(organizations: organizations, customProperties: customProperties)
        )
    }

    public func delete(
        organizations: [Swift.String]? = nil,
        customProperties: [GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete.CustomProperties]? = nil
    ) async throws(GitHub.Failure) {
        try await self.contract.enterprises.copilot.policies.copilotInTheCloud.organizations.delete(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Request.Delete(organizations: organizations, customProperties: customProperties)
        )
    }
}
