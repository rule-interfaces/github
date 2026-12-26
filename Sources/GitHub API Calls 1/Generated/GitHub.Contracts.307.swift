public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_3
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.SecretScanning {
    public struct PatternConfigurations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.SecretScanning {
    public var patternConfigurations: GitHub.Path.Orgs.Item.SecretScanning.PatternConfigurations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.SecretScanning.PatternConfigurations {
    public func get() async throws(GitHub.Failure) -> GitHub.SecretScanningPatternConfiguration { try await self.contract.orgs.secretScanning.patternConfigurations.get(org: self.org) }

    public func update(
        patternConfigVersion: Swift.String? = nil,
        providerPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.ProviderPatternSettings]? = nil,
        customPatternSettings: [GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update.CustomPatternSettings]? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Reply.Update {
        try await self.contract.orgs.secretScanning.patternConfigurations.update(
            org: self.org,
            GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Request.Update(
                patternConfigVersion: patternConfigVersion,
                providerPatternSettings: providerPatternSettings,
                customPatternSettings: customPatternSettings
            )
        )
    }
}
