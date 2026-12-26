public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_9
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Enterprise.CodeSecurity {
    public struct Configurations: Sendable {
        package let contract: GitHubContracts.API
        package let enterprise: Swift.String
    }
}

extension GitHub.Path.Enterprise.CodeSecurity {
    public var configurations: GitHub.Path.Enterprise.CodeSecurity.Configurations { .init(contract: contract, enterprise: enterprise) }
}

extension GitHub.Path.Enterprise.CodeSecurity.Configurations {
    public func list(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfiguration] {
        try await self.contract.enterprises.codeSecurity.configurations.list(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.ListQuery(perPage: perPage, before: before, after: after)
        )
    }

    public func create(
        name: Swift.String,
        description: Swift.String? = nil,
        advancedSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.AdvancedSecurity? = nil,
        codeSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeSecurity? = nil,
        dependencyGraph: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraph? = nil,
        dependencyGraphAutosubmitAction: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitAction? = nil,
        dependencyGraphAutosubmitActionOptions: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitActionOptions? = nil,
        dependabotAlerts: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotAlerts? = nil,
        dependabotReachability: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotReachability? = nil,
        dependabotSecurityUpdates: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotSecurityUpdates? = nil,
        codeScanningOptions: GitHub.CodeScanningOptions? = nil,
        codeScanningDefaultSetup: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDefaultSetup? = nil,
        codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions? = nil,
        codeScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDelegatedAlertDismissal? = nil,
        secretProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretProtection? = nil,
        secretScanning: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanning? = nil,
        secretScanningPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningPushProtection? = nil,
        secretScanningValidityChecks: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningValidityChecks? = nil,
        secretScanningNonProviderPatterns: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningNonProviderPatterns? = nil,
        secretScanningGenericSecrets: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecrets? = nil,
        secretScanningGenericSecretsPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecretsPushProtection? = nil,
        secretScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedAlertDismissal? = nil,
        secretScanningExtendedMetadata: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningExtendedMetadata? = nil,
        privateVulnerabilityReporting: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.PrivateVulnerabilityReporting? = nil,
        enforcement: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.Enforcement? = nil
    ) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration {
        try await self.contract.enterprises.codeSecurity.configurations.create(
            enterprise: self.enterprise,
            GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create(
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
                codeScanningOptions: codeScanningOptions,
                codeScanningDefaultSetup: codeScanningDefaultSetup,
                codeScanningDefaultSetupOptions: codeScanningDefaultSetupOptions,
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
}
