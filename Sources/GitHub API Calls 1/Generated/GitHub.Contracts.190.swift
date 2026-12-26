public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path.Orgs.Item.CodeSecurity {
    public struct Configuration: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity {
    public func configuration(_ configurationId: Int64) -> GitHub.Path.Orgs.Item.CodeSecurity.Configuration { .init(contract: contract, org: org, configurationId: configurationId) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configuration {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration {
        try await self.contract.orgs.codeSecurity.configurations.get(org: self.org, configurationId: self.configurationId)
    }

    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        advancedSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.AdvancedSecurity? = nil,
        codeSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeSecurity? = nil,
        dependencyGraph: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraph? = nil,
        dependencyGraphAutosubmitAction: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitAction? = nil,
        dependencyGraphAutosubmitActionOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitActionOptions? = nil,
        dependabotAlerts: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotAlerts? = nil,
        dependabotReachability: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotReachability? = nil,
        dependabotSecurityUpdates: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotSecurityUpdates? = nil,
        dependabotDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotDelegatedAlertDismissal? = nil,
        codeScanningDefaultSetup: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeScanningDefaultSetup? = nil,
        codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions? = nil,
        codeScanningOptions: GitHub.CodeScanningOptions? = nil,
        codeScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeScanningDelegatedAlertDismissal? = nil,
        secretProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretProtection? = nil,
        secretScanning: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanning? = nil,
        secretScanningPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningPushProtection? = nil,
        secretScanningDelegatedBypass: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedBypass? = nil,
        secretScanningDelegatedBypassOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedBypassOptions? = nil,
        secretScanningValidityChecks: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningValidityChecks? = nil,
        secretScanningNonProviderPatterns: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningNonProviderPatterns? = nil,
        secretScanningGenericSecrets: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecrets? = nil,
        secretScanningGenericSecretsPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecretsPushProtection? = nil,
        secretScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedAlertDismissal? = nil,
        secretScanningExtendedMetadata: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningExtendedMetadata? = nil,
        privateVulnerabilityReporting: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.PrivateVulnerabilityReporting? = nil,
        enforcement: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.Enforcement? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration? {
        try await self.contract.orgs.codeSecurity.configurations.update(
            org: self.org,
            configurationId: self.configurationId,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update(
                name: name,
                description: description,
                advancedSecurity: advancedSecurity,
                codeSecurity: codeSecurity,
                dependencyGraph: dependencyGraph,
                dependencyGraphAutosubmitAction: dependencyGraphAutosubmitAction,
                dependencyGraphAutosubmitActionOptions: dependencyGraphAutosubmitActionOptions,
                dependabotAlerts: dependabotAlerts,
                dependabotReachability: dependabotReachability,
                dependabotSecurityUpdates: dependabotSecurityUpdates,
                dependabotDelegatedAlertDismissal: dependabotDelegatedAlertDismissal,
                codeScanningDefaultSetup: codeScanningDefaultSetup,
                codeScanningDefaultSetupOptions: codeScanningDefaultSetupOptions,
                codeScanningOptions: codeScanningOptions,
                codeScanningDelegatedAlertDismissal: codeScanningDelegatedAlertDismissal,
                secretProtection: secretProtection,
                secretScanning: secretScanning,
                secretScanningPushProtection: secretScanningPushProtection,
                secretScanningDelegatedBypass: secretScanningDelegatedBypass,
                secretScanningDelegatedBypassOptions: secretScanningDelegatedBypassOptions,
                secretScanningValidityChecks: secretScanningValidityChecks,
                secretScanningNonProviderPatterns: secretScanningNonProviderPatterns,
                secretScanningGenericSecrets: secretScanningGenericSecrets,
                secretScanningGenericSecretsPushProtection: secretScanningGenericSecretsPushProtection,
                secretScanningDelegatedAlertDismissal: secretScanningDelegatedAlertDismissal,
                secretScanningExtendedMetadata: secretScanningExtendedMetadata,
                privateVulnerabilityReporting: privateVulnerabilityReporting,
                enforcement: enforcement
            )
        ).body
    }

    public func delete() async throws(GitHub.Failure) { try await self.contract.orgs.codeSecurity.configurations.delete(org: self.org, configurationId: self.configurationId) }

    public func attach(scope: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Attach.Scope, selectedRepositoryIds: [Int64]? = nil) async throws(GitHub.Failure) -> JSON {
        try await self.contract.orgs.codeSecurity.configurations.attach(
            org: self.org,
            configurationId: self.configurationId,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Attach(scope: scope, selectedRepositoryIds: selectedRepositoryIds)
        )
    }

    public func updateReply(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        advancedSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.AdvancedSecurity? = nil,
        codeSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeSecurity? = nil,
        dependencyGraph: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraph? = nil,
        dependencyGraphAutosubmitAction: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitAction? = nil,
        dependencyGraphAutosubmitActionOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitActionOptions? = nil,
        dependabotAlerts: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotAlerts? = nil,
        dependabotReachability: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotReachability? = nil,
        dependabotSecurityUpdates: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotSecurityUpdates? = nil,
        dependabotDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.DependabotDelegatedAlertDismissal? = nil,
        codeScanningDefaultSetup: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeScanningDefaultSetup? = nil,
        codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions? = nil,
        codeScanningOptions: GitHub.CodeScanningOptions? = nil,
        codeScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.CodeScanningDelegatedAlertDismissal? = nil,
        secretProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretProtection? = nil,
        secretScanning: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanning? = nil,
        secretScanningPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningPushProtection? = nil,
        secretScanningDelegatedBypass: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedBypass? = nil,
        secretScanningDelegatedBypassOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedBypassOptions? = nil,
        secretScanningValidityChecks: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningValidityChecks? = nil,
        secretScanningNonProviderPatterns: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningNonProviderPatterns? = nil,
        secretScanningGenericSecrets: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecrets? = nil,
        secretScanningGenericSecretsPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecretsPushProtection? = nil,
        secretScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedAlertDismissal? = nil,
        secretScanningExtendedMetadata: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.SecretScanningExtendedMetadata? = nil,
        privateVulnerabilityReporting: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.PrivateVulnerabilityReporting? = nil,
        enforcement: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update.Enforcement? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.CodeSecurityConfiguration?> {
        try await self.contract.orgs.codeSecurity.configurations.update(
            org: self.org,
            configurationId: self.configurationId,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Update(
                name: name,
                description: description,
                advancedSecurity: advancedSecurity,
                codeSecurity: codeSecurity,
                dependencyGraph: dependencyGraph,
                dependencyGraphAutosubmitAction: dependencyGraphAutosubmitAction,
                dependencyGraphAutosubmitActionOptions: dependencyGraphAutosubmitActionOptions,
                dependabotAlerts: dependabotAlerts,
                dependabotReachability: dependabotReachability,
                dependabotSecurityUpdates: dependabotSecurityUpdates,
                dependabotDelegatedAlertDismissal: dependabotDelegatedAlertDismissal,
                codeScanningDefaultSetup: codeScanningDefaultSetup,
                codeScanningDefaultSetupOptions: codeScanningDefaultSetupOptions,
                codeScanningOptions: codeScanningOptions,
                codeScanningDelegatedAlertDismissal: codeScanningDelegatedAlertDismissal,
                secretProtection: secretProtection,
                secretScanning: secretScanning,
                secretScanningPushProtection: secretScanningPushProtection,
                secretScanningDelegatedBypass: secretScanningDelegatedBypass,
                secretScanningDelegatedBypassOptions: secretScanningDelegatedBypassOptions,
                secretScanningValidityChecks: secretScanningValidityChecks,
                secretScanningNonProviderPatterns: secretScanningNonProviderPatterns,
                secretScanningGenericSecrets: secretScanningGenericSecrets,
                secretScanningGenericSecretsPushProtection: secretScanningGenericSecretsPushProtection,
                secretScanningDelegatedAlertDismissal: secretScanningDelegatedAlertDismissal,
                secretScanningExtendedMetadata: secretScanningExtendedMetadata,
                privateVulnerabilityReporting: privateVulnerabilityReporting,
                enforcement: enforcement
            )
        )
    }
}
