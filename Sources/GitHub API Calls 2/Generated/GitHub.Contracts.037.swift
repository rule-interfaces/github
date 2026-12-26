public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import JSON

extension GitHub.Path.Orgs.Item.Team.Copilot {
    public struct Customizations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let teamSlug: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Team.Copilot {
    public var customizations: GitHub.Path.Orgs.Item.Team.Copilot.Customizations { .init(contract: contract, org: org, teamSlug: teamSlug) }
}

extension GitHub.Path.Orgs.Item.Team.Copilot.Customizations {
    public func get() async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Get {
        try await self.contract.orgs.teams.copilot.customizations.get(org: self.org, teamSlug: self.teamSlug)
    }

    public func replace(
        pluginAssignments: [Swift.String: GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace.PluginAssignments]? = nil,
        extraKnownMarketplaces: [Swift.String: JSON]? = nil,
        additional: [Swift.String: JSON] = [:]
    ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Teams.Copilot.Customizations.Reply.Replace {
        try await self.contract.orgs.teams.copilot.customizations.replace(
            org: self.org,
            teamSlug: self.teamSlug,
            GitHubContracts3.Orgs.Teams.Copilot.Customizations.Request.Replace(pluginAssignments: pluginAssignments, extraKnownMarketplaces: extraKnownMarketplaces, additional: additional)
        )
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.teams.copilot.customizations.delete(org: self.org, teamSlug: self.teamSlug) }
}
