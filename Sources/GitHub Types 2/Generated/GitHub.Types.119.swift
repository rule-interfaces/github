public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlertSecurityVulnerability: Hashable, Sendable, JSON.Coded {
        public var package: GitHub.DependabotAlertPackage
        public var severity: GitHub.DependabotAlertSecurityVulnerability.Severity
        public var vulnerableVersionRange: Swift.String
        public var firstPatchedVersion: GitHub.DependabotAlertSecurityVulnerability.FirstPatchedVersion?

        public init(
            package: GitHub.DependabotAlertPackage,
            severity: GitHub.DependabotAlertSecurityVulnerability.Severity,
            vulnerableVersionRange: Swift.String,
            firstPatchedVersion: GitHub.DependabotAlertSecurityVulnerability.FirstPatchedVersion? = nil
        ) {
            self.package = package
            self.severity = severity
            self.vulnerableVersionRange = vulnerableVersionRange
            self.firstPatchedVersion = firstPatchedVersion
        }
    }
}

extension GitHub.DependabotAlertSecurityVulnerability.Severity {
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

extension GitHub.DependabotAlertSecurityVulnerability {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case critical
        case other(Swift.String)
    }
}

extension GitHub.DependabotAlertSecurityVulnerability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirstPatchedVersion: Hashable, Sendable, JSON.Coded {
        public var identifier: Swift.String

        public init(identifier: Swift.String) {
            self.identifier = identifier
        }
    }
}
