public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAndAnalysis: Hashable, Sendable, JSON.Coded {
        public var advancedSecurity: GitHub.SecurityAndAnalysis.AdvancedSecurity?
        public var codeSecurity: GitHub.SecurityAndAnalysis.CodeSecurity?
        public var dependabotSecurityUpdates: GitHub.SecurityAndAnalysis.DependabotSecurityUpdates?
        public var secretScanning: GitHub.SecurityAndAnalysis.SecretScanning?
        public var secretScanningPushProtection: GitHub.SecurityAndAnalysis.SecretScanningPushProtection?
        public var secretScanningNonProviderPatterns: GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns?
        public var secretScanningAiDetection: GitHub.SecurityAndAnalysis.SecretScanningAiDetection?
        public var secretScanningDelegatedAlertDismissal: GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal?
        public var secretScanningDelegatedBypass: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass?
        public var secretScanningDelegatedBypassOptions: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions?

        public init(
            advancedSecurity: GitHub.SecurityAndAnalysis.AdvancedSecurity? = nil,
            codeSecurity: GitHub.SecurityAndAnalysis.CodeSecurity? = nil,
            dependabotSecurityUpdates: GitHub.SecurityAndAnalysis.DependabotSecurityUpdates? = nil,
            secretScanning: GitHub.SecurityAndAnalysis.SecretScanning? = nil,
            secretScanningPushProtection: GitHub.SecurityAndAnalysis.SecretScanningPushProtection? = nil,
            secretScanningNonProviderPatterns: GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns? = nil,
            secretScanningAiDetection: GitHub.SecurityAndAnalysis.SecretScanningAiDetection? = nil,
            secretScanningDelegatedAlertDismissal: GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal? = nil,
            secretScanningDelegatedBypass: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass? = nil,
            secretScanningDelegatedBypassOptions: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions? = nil
        ) {
            self.advancedSecurity = advancedSecurity
            self.codeSecurity = codeSecurity
            self.dependabotSecurityUpdates = dependabotSecurityUpdates
            self.secretScanning = secretScanning
            self.secretScanningPushProtection = secretScanningPushProtection
            self.secretScanningNonProviderPatterns = secretScanningNonProviderPatterns
            self.secretScanningAiDetection = secretScanningAiDetection
            self.secretScanningDelegatedAlertDismissal = secretScanningDelegatedAlertDismissal
            self.secretScanningDelegatedBypass = secretScanningDelegatedBypass
            self.secretScanningDelegatedBypassOptions = secretScanningDelegatedBypassOptions
        }
    }
}

extension GitHub.SecurityAndAnalysis.AdvancedSecurity.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.AdvancedSecurity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.CodeSecurity.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.CodeSecurity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.DependabotSecurityUpdates.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.DependabotSecurityUpdates {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanning.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanning {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningPushProtection.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningPushProtection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningAiDetection.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningAiDetection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType {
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

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode {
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

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum ReviewerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case role
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case exempt
        case other(Swift.String)
    }
}

extension GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var reviewerId: Int64
        public var reviewerType: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType
        public var mode: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode?

        public init(
            reviewerId: Int64,
            reviewerType: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.ReviewerType,
            mode: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers.Mode? = nil
        ) {
            self.reviewerId = reviewerId
            self.reviewerType = reviewerType
            self.mode = mode
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedSecurity: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.AdvancedSecurity.Status?

        public init(status: GitHub.SecurityAndAnalysis.AdvancedSecurity.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeSecurity: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.CodeSecurity.Status?

        public init(status: GitHub.SecurityAndAnalysis.CodeSecurity.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotSecurityUpdates: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.DependabotSecurityUpdates.Status?

        public init(status: GitHub.SecurityAndAnalysis.DependabotSecurityUpdates.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanning: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanning.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanning.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningPushProtection: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanningPushProtection.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanningPushProtection.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningNonProviderPatterns: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanningNonProviderPatterns.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningAiDetection: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanningAiDetection.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanningAiDetection.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedAlertDismissal: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanningDelegatedAlertDismissal.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedBypass: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass.Status?

        public init(status: GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypass.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.SecurityAndAnalysis {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningDelegatedBypassOptions: Hashable, Sendable, JSON.Coded {
        public var reviewers: [GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers]?

        public init(reviewers: [GitHub.SecurityAndAnalysis.SecretScanningDelegatedBypassOptions.Reviewers]? = nil) {
            self.reviewers = reviewers
        }
    }
}
