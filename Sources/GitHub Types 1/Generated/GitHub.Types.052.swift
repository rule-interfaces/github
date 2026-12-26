public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCopilotCodeReviewPolicy: Hashable, Sendable, JSON.Coded {
        public var effectiveState: GitHub.OrganizationCopilotCodeReviewPolicy.EffectiveState
        public var editable: Bool
        public var managedBy: GitHub.OrganizationCopilotCodeReviewPolicy.ManagedBy
        public var configuredState: GitHub.OrganizationCopilotCodeReviewPolicy.ConfiguredState?

        public init(
            effectiveState: GitHub.OrganizationCopilotCodeReviewPolicy.EffectiveState,
            editable: Bool,
            managedBy: GitHub.OrganizationCopilotCodeReviewPolicy.ManagedBy,
            configuredState: GitHub.OrganizationCopilotCodeReviewPolicy.ConfiguredState? = nil
        ) {
            self.effectiveState = effectiveState
            self.editable = editable
            self.managedBy = managedBy
            self.configuredState = configuredState
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewPolicy.ConfiguredState {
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

extension GitHub.OrganizationCopilotCodeReviewPolicy.EffectiveState {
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

extension GitHub.OrganizationCopilotCodeReviewPolicy.ManagedBy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enterprise: "enterprise"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewPolicy {
    public enum ConfiguredState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.OrganizationCopilotCodeReviewPolicy {
    public enum EffectiveState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHub.OrganizationCopilotCodeReviewPolicy {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}
