public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCopilotCodeReviewSettings: Hashable, Sendable, JSON.Coded {
        public var defaultReviewEffort: GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort
        public var availableReviewEfforts: [Swift.String]

        public init(defaultReviewEffort: GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort, availableReviewEfforts: [Swift.String]) {
            self.defaultReviewEffort = defaultReviewEffort
            self.availableReviewEfforts = availableReviewEfforts
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort.ManagedBy {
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

extension GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case organization
        case other(Swift.String)
    }
}

extension GitHub.OrganizationCopilotCodeReviewSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultReviewEffort: Hashable, Sendable, JSON.Coded {
        public var effective: Swift.String
        public var githubDefault: Swift.String
        public var editable: Bool
        public var managedBy: GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort.ManagedBy
        public var configured: Swift.String?

        public init(
            effective: Swift.String,
            githubDefault: Swift.String,
            editable: Bool,
            managedBy: GitHub.OrganizationCopilotCodeReviewSettings.DefaultReviewEffort.ManagedBy,
            configured: Swift.String? = nil
        ) {
            self.effective = effective
            self.githubDefault = githubDefault
            self.editable = editable
            self.managedBy = managedBy
            self.configured = configured
        }
    }
}
