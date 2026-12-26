public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1
public import JSON

extension GitHub.Path.Enterprise.CodeSecurity {
    public struct Configuration: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
        package let configurationId: Int64
    }
}

extension GitHub.Path.Enterprise.CodeSecurity {
    public func configuration(_ configurationId: Int64) -> GitHub.Path.Enterprise.CodeSecurity.Configuration { .init(contract: contract, enterprise: enterprise, configurationId: configurationId) }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configuration {
    public func get() async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration {
        try await self.contract.enterprises.codeSecurity.configurations.get(enterprise: self.enterprise, configurationId: self.configurationId)
    }

    public func update(
        name: Swift.String? = nil,
        description: Swift.String? = nil,
        advancedSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.AdvancedSecurity? = nil,
        codeSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeSecurity? = nil,
        dependencyGraph: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraph? = nil,
        dependencyGraphAutosubmitAction: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitAction? = nil,
        dependencyGraphAutosubmitActionOptions: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitActionOptions? = nil,
        dependabotAlerts: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotAlerts? = nil,
        dependabotReachability: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotReachability? = nil,
        dependabotSecurityUpdates: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotSecurityUpdates? = nil,
        codeScanningDefaultSetup: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDefaultSetup? = nil,
        codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions? = nil,
        codeScanningOptions: GitHub.CodeScanningOptions? = nil,
        codeScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDelegatedAlertDismissal? = nil,
        secretProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretProtection? = nil,
        secretScanning: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanning? = nil,
        secretScanningPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningPushProtection? = nil,
        secretScanningValidityChecks: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningValidityChecks? = nil,
        secretScanningNonProviderPatterns: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningNonProviderPatterns? = nil,
        secretScanningGenericSecrets: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecrets? = nil,
        secretScanningGenericSecretsPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecretsPushProtection? = nil,
        secretScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedAlertDismissal? = nil,
        secretScanningExtendedMetadata: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningExtendedMetadata? = nil,
        privateVulnerabilityReporting: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.PrivateVulnerabilityReporting? = nil,
        enforcement: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.Enforcement? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration {
        try await self.contract.enterprises.codeSecurity.configurations.update(
            enterprise: self.enterprise,
            configurationId: self.configurationId,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update(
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
                codeScanningDefaultSetup: codeScanningDefaultSetup,
                codeScanningDefaultSetupOptions: codeScanningDefaultSetupOptions,
                codeScanningOptions: codeScanningOptions,
                codeScanningDelegatedAlertDismissal: codeScanningDelegatedAlertDismissal,
                secretProtection: secretProtection,
                secretScanning: secretScanning,
                secretScanningPushProtection: secretScanningPushProtection,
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

    public func delete() async throws(GitHub.Failure) { try await self.contract.enterprises.codeSecurity.configurations.delete(enterprise: self.enterprise, configurationId: self.configurationId) }

    public func attach(scope: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach.Scope) async throws(GitHub.Failure) -> JSON {
        try await self.contract.enterprises.codeSecurity.configurations.attach(
            enterprise: self.enterprise,
            configurationId: self.configurationId,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach(scope: scope)
        )
    }
}
