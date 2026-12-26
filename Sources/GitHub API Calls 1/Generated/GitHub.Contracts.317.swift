public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Settings {
    public struct NetworkConfigurations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings {
    public var networkConfigurations: GitHub.Path.Orgs.Item.Settings.NetworkConfigurations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Settings.NetworkConfigurations {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.List {
        try await self.contract.orgs.settings.networkConfigurations.list(org: self.org, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.ListQuery(perPage: perPage, page: page)).body
    }

    public func create(
        name: Swift.String,
        networkSettingsIds: [Swift.String],
        computeService: GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create.ComputeService? = nil,
        failoverNetworkSettingsIds: [Swift.String]? = nil,
        failoverNetworkEnabled: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHub.NetworkConfiguration {
        try await self.contract.orgs.settings.networkConfigurations.create(
            org: self.org,
            GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.Create(
                name: name,
                networkSettingsIds: networkSettingsIds,
                computeService: computeService,
                failoverNetworkSettingsIds: failoverNetworkSettingsIds,
                failoverNetworkEnabled: failoverNetworkEnabled
            )
        )
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.ListHeaders, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Reply.List> {
        try await self.contract.orgs.settings.networkConfigurations.list(org: self.org, GitHubContracts3.Orgs.Settings.NetworkConfigurations.Request.ListQuery(perPage: perPage, page: page))
    }
}
