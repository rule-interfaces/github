public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSecurityConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?
        public var targetType: GitHub.CodeSecurityConfiguration.TargetType?
        public var description: Swift.String?
        public var advancedSecurity: GitHub.CodeSecurityConfiguration.AdvancedSecurity?
        public var dependencyGraph: GitHub.CodeSecurityConfiguration.DependencyGraph?
        public var dependencyGraphAutosubmitAction: GitHub.CodeSecurityConfiguration.DependencyGraphAutosubmitAction?
        public var dependencyGraphAutosubmitActionOptions: GitHub.CodeSecurityConfiguration.DependencyGraphAutosubmitActionOptions?
        public var dependabotAlerts: GitHub.CodeSecurityConfiguration.DependabotAlerts?
        public var dependabotReachability: GitHub.CodeSecurityConfiguration.DependabotReachability?
        public var dependabotSecurityUpdates: GitHub.CodeSecurityConfiguration.DependabotSecurityUpdates?
        public var dependabotDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.DependabotDelegatedAlertDismissal?
        public var codeScanningOptions: GitHub.CodeSecurityConfiguration.CodeScanningOptions?
        public var codeScanningDefaultSetup: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetup?
        public var codeScanningDefaultSetupOptions: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions?
        public var codeScanningDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.CodeScanningDelegatedAlertDismissal?
        public var secretScanning: GitHub.CodeSecurityConfiguration.SecretScanning?
        public var secretScanningPushProtection: GitHub.CodeSecurityConfiguration.SecretScanningPushProtection?
        public var secretScanningDelegatedBypass: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypass?
        public var secretScanningDelegatedBypassOptions: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions?
        public var secretScanningValidityChecks: GitHub.CodeSecurityConfiguration.SecretScanningValidityChecks?
        public var secretScanningNonProviderPatterns: GitHub.CodeSecurityConfiguration.SecretScanningNonProviderPatterns?
        public var secretScanningGenericSecrets: GitHub.CodeSecurityConfiguration.SecretScanningGenericSecrets?
        public var secretScanningGenericSecretsPushProtection: GitHub.CodeSecurityConfiguration.SecretScanningGenericSecretsPushProtection?
        public var secretScanningDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedAlertDismissal?
        public var secretScanningExtendedMetadata: GitHub.CodeSecurityConfiguration.SecretScanningExtendedMetadata?
        public var privateVulnerabilityReporting: GitHub.CodeSecurityConfiguration.PrivateVulnerabilityReporting?
        public var enforcement: GitHub.CodeSecurityConfiguration.Enforcement?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64? = nil,
            name: Swift.String? = nil,
            targetType: GitHub.CodeSecurityConfiguration.TargetType? = nil,
            description: Swift.String? = nil,
            advancedSecurity: GitHub.CodeSecurityConfiguration.AdvancedSecurity? = nil,
            dependencyGraph: GitHub.CodeSecurityConfiguration.DependencyGraph? = nil,
            dependencyGraphAutosubmitAction: GitHub.CodeSecurityConfiguration.DependencyGraphAutosubmitAction? = nil,
            dependencyGraphAutosubmitActionOptions: GitHub.CodeSecurityConfiguration.DependencyGraphAutosubmitActionOptions? = nil,
            dependabotAlerts: GitHub.CodeSecurityConfiguration.DependabotAlerts? = nil,
            dependabotReachability: GitHub.CodeSecurityConfiguration.DependabotReachability? = nil,
            dependabotSecurityUpdates: GitHub.CodeSecurityConfiguration.DependabotSecurityUpdates? = nil,
            dependabotDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.DependabotDelegatedAlertDismissal? = nil,
            codeScanningOptions: GitHub.CodeSecurityConfiguration.CodeScanningOptions? = nil,
            codeScanningDefaultSetup: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetup? = nil,
            codeScanningDefaultSetupOptions: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions? = nil,
            codeScanningDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.CodeScanningDelegatedAlertDismissal? = nil,
            secretScanning: GitHub.CodeSecurityConfiguration.SecretScanning? = nil,
            secretScanningPushProtection: GitHub.CodeSecurityConfiguration.SecretScanningPushProtection? = nil,
            secretScanningDelegatedBypass: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypass? = nil,
            secretScanningDelegatedBypassOptions: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions? = nil,
            secretScanningValidityChecks: GitHub.CodeSecurityConfiguration.SecretScanningValidityChecks? = nil,
            secretScanningNonProviderPatterns: GitHub.CodeSecurityConfiguration.SecretScanningNonProviderPatterns? = nil,
            secretScanningGenericSecrets: GitHub.CodeSecurityConfiguration.SecretScanningGenericSecrets? = nil,
            secretScanningGenericSecretsPushProtection: GitHub.CodeSecurityConfiguration.SecretScanningGenericSecretsPushProtection? = nil,
            secretScanningDelegatedAlertDismissal: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedAlertDismissal? = nil,
            secretScanningExtendedMetadata: GitHub.CodeSecurityConfiguration.SecretScanningExtendedMetadata? = nil,
            privateVulnerabilityReporting: GitHub.CodeSecurityConfiguration.PrivateVulnerabilityReporting? = nil,
            enforcement: GitHub.CodeSecurityConfiguration.Enforcement? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.targetType = targetType
            self.description = description
            self.advancedSecurity = advancedSecurity
            self.dependencyGraph = dependencyGraph
            self.dependencyGraphAutosubmitAction = dependencyGraphAutosubmitAction
            self.dependencyGraphAutosubmitActionOptions = dependencyGraphAutosubmitActionOptions
            self.dependabotAlerts = dependabotAlerts
            self.dependabotReachability = dependabotReachability
            self.dependabotSecurityUpdates = dependabotSecurityUpdates
            self.dependabotDelegatedAlertDismissal = dependabotDelegatedAlertDismissal
            self.codeScanningOptions = codeScanningOptions
            self.codeScanningDefaultSetup = codeScanningDefaultSetup
            self.codeScanningDefaultSetupOptions = codeScanningDefaultSetupOptions
            self.codeScanningDelegatedAlertDismissal = codeScanningDelegatedAlertDismissal
            self.secretScanning = secretScanning
            self.secretScanningPushProtection = secretScanningPushProtection
            self.secretScanningDelegatedBypass = secretScanningDelegatedBypass
            self.secretScanningDelegatedBypassOptions = secretScanningDelegatedBypassOptions
            self.secretScanningValidityChecks = secretScanningValidityChecks
            self.secretScanningNonProviderPatterns = secretScanningNonProviderPatterns
            self.secretScanningGenericSecrets = secretScanningGenericSecrets
            self.secretScanningGenericSecretsPushProtection = secretScanningGenericSecretsPushProtection
            self.secretScanningDelegatedAlertDismissal = secretScanningDelegatedAlertDismissal
            self.secretScanningExtendedMetadata = secretScanningExtendedMetadata
            self.privateVulnerabilityReporting = privateVulnerabilityReporting
            self.enforcement = enforcement
            self.url = url
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.CodeSecurityConfiguration.TargetType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "global": .global
            case "organization": .organization
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .global: "global"
        case .organization: "organization"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeSecurityConfiguration.AdvancedSecurity {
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

extension GitHub.CodeSecurityConfiguration.DependencyGraph {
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

extension GitHub.CodeSecurityConfiguration.DependencyGraphAutosubmitAction {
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

extension GitHub.CodeSecurityConfiguration.DependabotAlerts {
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

extension GitHub.CodeSecurityConfiguration.DependabotReachability {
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

extension GitHub.CodeSecurityConfiguration.DependabotSecurityUpdates {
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

extension GitHub.CodeSecurityConfiguration.DependabotDelegatedAlertDismissal {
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

extension GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetup {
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

extension GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions.RunnerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "labeled": .labeled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .standard: "standard"
        case .labeled: "labeled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration.CodeScanningDelegatedAlertDismissal {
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

extension GitHub.CodeSecurityConfiguration.SecretScanning {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningPushProtection {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypass {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "TEAM": .team
            case "ROLE": .role
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .team: "TEAM"
        case .role: "ROLE"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.Mode {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "EXEMPT": .exempt
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .always: "ALWAYS"
        case .exempt: "EXEMPT"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum ReviewerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case role
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case exempt
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var reviewerId: Int64
        public var reviewerType: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType
        public var mode: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.Mode?
        public var securityConfigurationId: Int64?

        public init(
            reviewerId: Int64,
            reviewerType: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType,
            mode: GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers.Mode? = nil,
            securityConfigurationId: Int64? = nil
        ) {
            self.reviewerId = reviewerId
            self.reviewerType = reviewerType
            self.mode = mode
            self.securityConfigurationId = securityConfigurationId
        }
    }
}

extension GitHub.CodeSecurityConfiguration.SecretScanningValidityChecks {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningNonProviderPatterns {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningGenericSecrets {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningGenericSecretsPushProtection {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningDelegatedAlertDismissal {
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

extension GitHub.CodeSecurityConfiguration.SecretScanningExtendedMetadata {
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

extension GitHub.CodeSecurityConfiguration.PrivateVulnerabilityReporting {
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

extension GitHub.CodeSecurityConfiguration.Enforcement {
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

extension GitHub.CodeSecurityConfiguration {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case organization
        case enterprise
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum AdvancedSecurity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case codeSecurity
        case secretProtection
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependencyGraph: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependencyGraphAutosubmitAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependencyGraphAutosubmitActionOptions: Hashable, Sendable, JSON.Coded {
        public var labeledRunners: Bool?

        public init(labeledRunners: Bool? = nil) {
            self.labeledRunners = labeledRunners
        }
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependabotAlerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependabotReachability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependabotSecurityUpdates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum DependabotDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningOptions: Hashable, Sendable, JSON.Coded {
        public var allowAdvanced: Bool?

        public init(allowAdvanced: Bool? = nil) {
            self.allowAdvanced = allowAdvanced
        }
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum CodeScanningDefaultSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningDefaultSetupOptions: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions.RunnerType?
        public var runnerLabel: Swift.String?

        public init(runnerType: GitHub.CodeSecurityConfiguration.CodeScanningDefaultSetupOptions.RunnerType? = nil, runnerLabel: Swift.String? = nil) {
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
        }
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum CodeScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningDelegatedBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedBypassOptions: Hashable, Sendable, JSON.Coded {
        public var reviewers: [GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers]?

        public init(reviewers: [GitHub.CodeSecurityConfiguration.SecretScanningDelegatedBypassOptions.Reviewers]? = nil) {
            self.reviewers = reviewers
        }
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningValidityChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningNonProviderPatterns: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningGenericSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningGenericSecretsPushProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum SecretScanningExtendedMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum PrivateVulnerabilityReporting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case notSet
        case other(Swift.String)
    }
}

extension GitHub.CodeSecurityConfiguration {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforced
        case unenforced
        case enterpriseEnforced
        case other(Swift.String)
    }
}
