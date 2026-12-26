public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryCopilotCodeReviewSettings: Hashable, Sendable, JSON.Coded {
        public var reviewEffort: GitHub.RepositoryCopilotCodeReviewSettings.ReviewEffort
        public var availableReviewEfforts: [Swift.String]
        public var severityFilter: GitHub.RepositoryCopilotCodeReviewSettings.SeverityFilter
        public var customInstructionsEnabled: Bool
        public var mcpEnabled: Bool
        public var crossRepoContextEnabled: Bool

        public init(
            reviewEffort: GitHub.RepositoryCopilotCodeReviewSettings.ReviewEffort,
            availableReviewEfforts: [Swift.String],
            severityFilter: GitHub.RepositoryCopilotCodeReviewSettings.SeverityFilter,
            customInstructionsEnabled: Bool,
            mcpEnabled: Bool,
            crossRepoContextEnabled: Bool
        ) {
            self.reviewEffort = reviewEffort
            self.availableReviewEfforts = availableReviewEfforts
            self.severityFilter = severityFilter
            self.customInstructionsEnabled = customInstructionsEnabled
            self.mcpEnabled = mcpEnabled
            self.crossRepoContextEnabled = crossRepoContextEnabled
        }
    }
}

extension GitHub.RepositoryCopilotCodeReviewSettings.SeverityFilter {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "no_filter": .noFilter
            case "low": .low
            case "low_and_medium": .lowAndMedium
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .noFilter: "no_filter"
        case .low: "low"
        case .lowAndMedium: "low_and_medium"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryCopilotCodeReviewSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewEffort: Hashable, Sendable, JSON.Coded {
        public var effective: Swift.String
        public var configured: Swift.String?

        public init(effective: Swift.String, configured: Swift.String? = nil) {
            self.effective = effective
            self.configured = configured
        }
    }
}

extension GitHub.RepositoryCopilotCodeReviewSettings {
    public enum SeverityFilter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noFilter
        case low
        case lowAndMedium
        case other(Swift.String)
    }
}
