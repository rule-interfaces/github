public import GitHub
import GitHub_API_Contracts_12
public import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Orgs.Item.CodeSecurity {
    public struct Configurations: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.CodeSecurity {
    public var configurations: GitHub.Path.Orgs.Item.CodeSecurity.Configurations { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.CodeSecurity.Configurations {
    public func list(
        targetType: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.ListQuery.TargetType? = nil,
        perPage: Int64? = nil,
        before: Swift.String? = nil,
        after: Swift.String? = nil
    ) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfiguration] {
        try await self.contract.orgs.codeSecurity.configurations.list(
            org: self.org,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.ListQuery(targetType: targetType, perPage: perPage, before: before, after: after)
        )
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        advancedSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.AdvancedSecurity? = nil,
        codeSecurity: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.CodeSecurity? = nil,
        dependencyGraph: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependencyGraph? = nil,
        dependencyGraphAutosubmitAction: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitAction? = nil,
        dependencyGraphAutosubmitActionOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitActionOptions? = nil,
        dependabotAlerts: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependabotAlerts? = nil,
        dependabotReachability: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependabotReachability? = nil,
        dependabotSecurityUpdates: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependabotSecurityUpdates? = nil,
        dependabotDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.DependabotDelegatedAlertDismissal? = nil,
        codeScanningOptions: GitHub.CodeScanningOptions? = nil,
        codeScanningDefaultSetup: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.CodeScanningDefaultSetup? = nil,
        codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions? = nil,
        codeScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.CodeScanningDelegatedAlertDismissal? = nil,
        secretProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretProtection? = nil,
        secretScanning: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanning? = nil,
        secretScanningPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningPushProtection? = nil,
        secretScanningDelegatedBypass: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedBypass? = nil,
        secretScanningDelegatedBypassOptions: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedBypassOptions? = nil,
        secretScanningValidityChecks: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningValidityChecks? = nil,
        secretScanningNonProviderPatterns: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningNonProviderPatterns? = nil,
        secretScanningGenericSecrets: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecrets? = nil,
        secretScanningGenericSecretsPushProtection: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecretsPushProtection? = nil,
        secretScanningDelegatedAlertDismissal: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedAlertDismissal? = nil,
        secretScanningExtendedMetadata: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.SecretScanningExtendedMetadata? = nil,
        privateVulnerabilityReporting: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.PrivateVulnerabilityReporting? = nil,
        enforcement: GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create.Enforcement? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration {
        try await self.contract.orgs.codeSecurity.configurations.create(
            org: self.org,
            GitHubContracts2.Orgs.CodeSecurity.Configurations.Request.Create(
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
                codeScanningOptions: codeScanningOptions,
                codeScanningDefaultSetup: codeScanningDefaultSetup,
                codeScanningDefaultSetupOptions: codeScanningDefaultSetupOptions,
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
