public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Settings {
    public struct NetworkConfiguration: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let networkConfigurationId: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings {
    public func networkConfiguration(_ networkConfigurationId: Swift.String) -> GitHub.Path.Orgs.Item.Settings.NetworkConfiguration {
        .init(contract: contract, org: org, networkConfigurationId: networkConfigurationId)
    }
}

extension GitHub.Path.Orgs.Item.Settings.NetworkConfiguration {
    public func get() async throws(GitHub.Failure) -> GitHub.NetworkConfiguration {
        try await self.contract.orgs.settings.networkConfigurations.get(org: self.org, networkConfigurationId: self.networkConfigurationId).body
    }

    public func update(
        name: Swift.String? = nil,
        computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update.ComputeService? = nil,
        networkSettingsIds: [Swift.String]? = nil,
        failoverNetworkSettingsIds: [Swift.String]? = nil,
        failoverNetworkEnabled: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.NetworkConfiguration {
        try await self.contract.orgs.settings.networkConfigurations.update(
            org: self.org,
            networkConfigurationId: self.networkConfigurationId,
            GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Update(
                name: name,
                computeService: computeService,
                networkSettingsIds: networkSettingsIds,
                failoverNetworkSettingsIds: failoverNetworkSettingsIds,
                failoverNetworkEnabled: failoverNetworkEnabled
            )
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.settings.networkConfigurations.delete(org: self.org, networkConfigurationId: self.networkConfigurationId) }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.GetHeaders, GitHub.NetworkConfiguration> {
        try await self.contract.orgs.settings.networkConfigurations.get(org: self.org, networkConfigurationId: self.networkConfigurationId)
    }
}
