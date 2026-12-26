public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleParamsCodeScanningTool: Hashable, Sendable, JSON.Coded {
        public var alertsThreshold: GitHub.RepositoryRuleParamsCodeScanningTool.AlertsThreshold
        public var securityAlertsThreshold: GitHub.RepositoryRuleParamsCodeScanningTool.SecurityAlertsThreshold
        public var tool: Swift.String

        public init(
            alertsThreshold: GitHub.RepositoryRuleParamsCodeScanningTool.AlertsThreshold,
            securityAlertsThreshold: GitHub.RepositoryRuleParamsCodeScanningTool.SecurityAlertsThreshold,
            tool: Swift.String
        ) {
            self.alertsThreshold = alertsThreshold
            self.securityAlertsThreshold = securityAlertsThreshold
            self.tool = tool
        }
    }
}

extension GitHub.RepositoryRuleParamsCodeScanningTool.AlertsThreshold {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "errors": .errors
            case "errors_and_warnings": .errorsAndWarnings
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .errors: "errors"
        case .errorsAndWarnings: "errors_and_warnings"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleParamsCodeScanningTool.SecurityAlertsThreshold {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "critical": .critical
            case "high_or_higher": .highOrHigher
            case "medium_or_higher": .mediumOrHigher
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .critical: "critical"
        case .highOrHigher: "high_or_higher"
        case .mediumOrHigher: "medium_or_higher"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleParamsCodeScanningTool {
    public enum AlertsThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case errors
        case errorsAndWarnings
        case all
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleParamsCodeScanningTool {
    public enum SecurityAlertsThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case critical
        case highOrHigher
        case mediumOrHigher
        case all
        case other(Swift.String)
    }
}
