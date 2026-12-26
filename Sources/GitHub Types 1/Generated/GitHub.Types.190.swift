public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlertRuleSummary: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String?
        public var name: Swift.String?
        public var severity: GitHub.CodeScanningAlertRuleSummary.Severity?
        public var securitySeverityLevel: GitHub.CodeScanningAlertRuleSummary.SecuritySeverityLevel?
        public var description: Swift.String?
        public var fullDescription: Swift.String?
        public var tags: [Swift.String]?
        public var help: Swift.String?
        public var helpUri: Swift.String?

        public init(
            id: Swift.String? = nil,
            name: Swift.String? = nil,
            severity: GitHub.CodeScanningAlertRuleSummary.Severity? = nil,
            securitySeverityLevel: GitHub.CodeScanningAlertRuleSummary.SecuritySeverityLevel? = nil,
            description: Swift.String? = nil,
            fullDescription: Swift.String? = nil,
            tags: [Swift.String]? = nil,
            help: Swift.String? = nil,
            helpUri: Swift.String? = nil
        ) {
            self.id = id
            self.name = name
            self.severity = severity
            self.securitySeverityLevel = securitySeverityLevel
            self.description = description
            self.fullDescription = fullDescription
            self.tags = tags
            self.help = help
            self.helpUri = helpUri
        }
    }
}

extension GitHub.CodeScanningAlertRuleSummary.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "note": .note
            case "warning": .warning
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .note: "note"
        case .warning: "warning"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertRuleSummary.SecuritySeverityLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertRuleSummary {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case note
        case warning
        case error
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAlertRuleSummary {
    public enum SecuritySeverityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(Swift.String)
    }
}
