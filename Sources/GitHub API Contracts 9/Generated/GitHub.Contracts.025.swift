public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Enterprises.CodeSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            var defaults: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults { get }
            var repositories: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories { get }
            func list(enterprise: Swift.String, _ query: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfiguration]
            func create(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration
            func get(enterprise: Swift.String, configurationId: Int64) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration
            func update(
                enterprise: Swift.String,
                configurationId: Int64,
                _ request: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.CodeSecurityConfiguration
            func delete(enterprise: Swift.String, configurationId: Int64) async throws(GitHub.Failure)
            func attach(enterprise: Swift.String, configurationId: Int64, _ request: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach) async throws(GitHub.Failure) -> JSON
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations: HTTP.Interface {}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "code-security/configurations"
        HTTP.Query.form(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "enterprises"
        \.enterprise
        "code-security/configurations"
        HTTP.Body.json(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("enterprises/{}/code-security/configurations/defaults")
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
        HTTP.Body.json(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Attach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
        "attach"
        HTTP.Body.json(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var description: Swift.String?
        public var advancedSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.AdvancedSecurity?
        public var codeSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeSecurity?
        public var dependencyGraph: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraph?
        public var dependencyGraphAutosubmitAction: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitAction?
        public var dependencyGraphAutosubmitActionOptions: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitActionOptions?
        public var dependabotAlerts: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotAlerts?
        public var dependabotReachability: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotReachability?
        public var dependabotSecurityUpdates: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotSecurityUpdates?
        public var codeScanningOptions: GitHub.CodeScanningOptions?
        public var codeScanningDefaultSetup: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDefaultSetup?
        public var codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions?
        public var codeScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDelegatedAlertDismissal?
        public var secretProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretProtection?
        public var secretScanning: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanning?
        public var secretScanningPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningPushProtection?
        public var secretScanningValidityChecks: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningValidityChecks?
        public var secretScanningNonProviderPatterns: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningNonProviderPatterns?
        public var secretScanningGenericSecrets: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecrets?
        public var secretScanningGenericSecretsPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecretsPushProtection?
        public var secretScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedAlertDismissal?
        public var secretScanningExtendedMetadata: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningExtendedMetadata?
        public var privateVulnerabilityReporting: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.PrivateVulnerabilityReporting?
        public var enforcement: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.Enforcement?

        public init(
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
        ) {
            self.name = name
            self.description = description
            self.advancedSecurity = advancedSecurity
            self.codeSecurity = codeSecurity
            self.dependencyGraph = dependencyGraph
            self.dependencyGraphAutosubmitAction = dependencyGraphAutosubmitAction
            self.dependencyGraphAutosubmitActionOptions = dependencyGraphAutosubmitActionOptions
            self.dependabotAlerts = dependabotAlerts
            self.dependabotReachability = dependabotReachability
            self.dependabotSecurityUpdates = dependabotSecurityUpdates
            self.codeScanningOptions = codeScanningOptions
            self.codeScanningDefaultSetup = codeScanningDefaultSetup
            self.codeScanningDefaultSetupOptions = codeScanningDefaultSetupOptions
            self.codeScanningDelegatedAlertDismissal = codeScanningDelegatedAlertDismissal
            self.secretProtection = secretProtection
            self.secretScanning = secretScanning
            self.secretScanningPushProtection = secretScanningPushProtection
            self.secretScanningValidityChecks = secretScanningValidityChecks
            self.secretScanningNonProviderPatterns = secretScanningNonProviderPatterns
            self.secretScanningGenericSecrets = secretScanningGenericSecrets
            self.secretScanningGenericSecretsPushProtection = secretScanningGenericSecretsPushProtection
            self.secretScanningDelegatedAlertDismissal = secretScanningDelegatedAlertDismissal
            self.secretScanningExtendedMetadata = secretScanningExtendedMetadata
            self.privateVulnerabilityReporting = privateVulnerabilityReporting
            self.enforcement = enforcement
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var description: Swift.String?
        public var advancedSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.AdvancedSecurity?
        public var codeSecurity: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeSecurity?
        public var dependencyGraph: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraph?
        public var dependencyGraphAutosubmitAction: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitAction?
        public var dependencyGraphAutosubmitActionOptions: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitActionOptions?
        public var dependabotAlerts: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotAlerts?
        public var dependabotReachability: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotReachability?
        public var dependabotSecurityUpdates: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotSecurityUpdates?
        public var codeScanningDefaultSetup: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDefaultSetup?
        public var codeScanningDefaultSetupOptions: GitHub.CodeScanningDefaultSetupOptions?
        public var codeScanningOptions: GitHub.CodeScanningOptions?
        public var codeScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDelegatedAlertDismissal?
        public var secretProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretProtection?
        public var secretScanning: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanning?
        public var secretScanningPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningPushProtection?
        public var secretScanningValidityChecks: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningValidityChecks?
        public var secretScanningNonProviderPatterns: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningNonProviderPatterns?
        public var secretScanningGenericSecrets: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecrets?
        public var secretScanningGenericSecretsPushProtection: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecretsPushProtection?
        public var secretScanningDelegatedAlertDismissal: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedAlertDismissal?
        public var secretScanningExtendedMetadata: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningExtendedMetadata?
        public var privateVulnerabilityReporting: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.PrivateVulnerabilityReporting?
        public var enforcement: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.Enforcement?

        public init(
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
        ) {
            self.name = name
            self.description = description
            self.advancedSecurity = advancedSecurity
            self.codeSecurity = codeSecurity
            self.dependencyGraph = dependencyGraph
            self.dependencyGraphAutosubmitAction = dependencyGraphAutosubmitAction
            self.dependencyGraphAutosubmitActionOptions = dependencyGraphAutosubmitActionOptions
            self.dependabotAlerts = dependabotAlerts
            self.dependabotReachability = dependabotReachability
            self.dependabotSecurityUpdates = dependabotSecurityUpdates
            self.codeScanningDefaultSetup = codeScanningDefaultSetup
            self.codeScanningDefaultSetupOptions = codeScanningDefaultSetupOptions
            self.codeScanningOptions = codeScanningOptions
            self.codeScanningDelegatedAlertDismissal = codeScanningDelegatedAlertDismissal
            self.secretProtection = secretProtection
            self.secretScanning = secretScanning
            self.secretScanningPushProtection = secretScanningPushProtection
            self.secretScanningValidityChecks = secretScanningValidityChecks
            self.secretScanningNonProviderPatterns = secretScanningNonProviderPatterns
            self.secretScanningGenericSecrets = secretScanningGenericSecrets
            self.secretScanningGenericSecretsPushProtection = secretScanningGenericSecretsPushProtection
            self.secretScanningDelegatedAlertDismissal = secretScanningDelegatedAlertDismissal
            self.secretScanningExtendedMetadata = secretScanningExtendedMetadata
            self.privateVulnerabilityReporting = privateVulnerabilityReporting
            self.enforcement = enforcement
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attach: Hashable, Sendable, JSON.Coded {
        public var scope: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach.Scope

        public init(scope: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach.Scope) {
            self.scope = scope
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.AdvancedSecurity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "code_security": .codeSecurity
            case "secret_protection": .secretProtection
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .codeSecurity: "code_security"
        case .secretProtection: "secret_protection"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeSecurity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraph {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependencyGraphAutosubmitAction {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotAlerts {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotReachability {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.DependabotSecurityUpdates {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDefaultSetup {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.CodeScanningDelegatedAlertDismissal {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanning {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningPushProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningValidityChecks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningNonProviderPatterns {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecrets {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningGenericSecretsPushProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningDelegatedAlertDismissal {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.SecretScanningExtendedMetadata {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.PrivateVulnerabilityReporting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enforced": .enforced
            case "unenforced": .unenforced
            case "enterprise_enforced": .enterpriseEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enforced: "enforced"
        case .unenforced: "unenforced"
        case .enterpriseEnforced: "enterprise_enforced"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum AdvancedSecurity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case codeSecurity
        case secretProtection
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum CodeSecurity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum DependencyGraph: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum DependencyGraphAutosubmitAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependencyGraphAutosubmitActionOptions: Hashable, Sendable, JSON.Coded {
        public var labeledRunners: Bool?

        public init(labeledRunners: Bool? = nil) {
            self.labeledRunners = labeledRunners
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum DependabotAlerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum DependabotReachability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum DependabotSecurityUpdates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum CodeScanningDefaultSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum CodeScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningValidityChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningNonProviderPatterns: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningGenericSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningGenericSecretsPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum SecretScanningExtendedMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum PrivateVulnerabilityReporting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Create {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforced
        case unenforced
        case enterpriseEnforced
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.AdvancedSecurity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "code_security": .codeSecurity
            case "secret_protection": .secretProtection
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .codeSecurity: "code_security"
        case .secretProtection: "secret_protection"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeSecurity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraph {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependencyGraphAutosubmitAction {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotAlerts {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotReachability {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.DependabotSecurityUpdates {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDefaultSetup {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.CodeScanningDelegatedAlertDismissal {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanning {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningPushProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningValidityChecks {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningNonProviderPatterns {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecrets {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningGenericSecretsPushProtection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningDelegatedAlertDismissal {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.SecretScanningExtendedMetadata {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.PrivateVulnerabilityReporting {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update.Enforcement {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enforced": .enforced
            case "unenforced": .unenforced
            case "enterprise_enforced": .enterpriseEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enforced: "enforced"
        case .unenforced: "unenforced"
        case .enterpriseEnforced: "enterprise_enforced"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum AdvancedSecurity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case codeSecurity
        case secretProtection
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum CodeSecurity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum DependencyGraph: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum DependencyGraphAutosubmitAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependencyGraphAutosubmitActionOptions: Hashable, Sendable, JSON.Coded {
        public var labeledRunners: Bool?

        public init(labeledRunners: Bool? = nil) {
            self.labeledRunners = labeledRunners
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum DependabotAlerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum DependabotReachability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum DependabotSecurityUpdates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum CodeScanningDefaultSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum CodeScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningValidityChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningNonProviderPatterns: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningGenericSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningGenericSecretsPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum SecretScanningExtendedMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum PrivateVulnerabilityReporting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Update {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforced
        case unenforced
        case enterpriseEnforced
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_without_configurations": .allWithoutConfigurations
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .allWithoutConfigurations: "all_without_configurations"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Request.Attach {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allWithoutConfigurations
        case other(Swift.String)
    }
}
