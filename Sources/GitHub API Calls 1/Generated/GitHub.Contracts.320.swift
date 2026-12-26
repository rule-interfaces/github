public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply

extension GitHub.Path.Orgs.Item.Settings {
    public struct NetworkSettingsStep: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let networkSettingsId: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Settings {
    public func networkSettings(_ networkSettingsId: Swift.String) -> GitHub.Path.Orgs.Item.Settings.NetworkSettingsStep { .init(contract: contract, org: org, networkSettingsId: networkSettingsId) }
}

extension GitHub.Path.Orgs.Item.Settings.NetworkSettingsStep {
    public func get() async throws(GitHub.Failure) -> GitHub.NetworkSettings {
        try await self.contract.orgs.settings.networkSettings.get(org: self.org, networkSettingsId: self.networkSettingsId).body
    }

    public func getReply() async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.Settings.NetworkSettings.Reply.GetHeaders, GitHub.NetworkSettings> {
        try await self.contract.orgs.settings.networkSettings.get(org: self.org, networkSettingsId: self.networkSettingsId)
    }
}
