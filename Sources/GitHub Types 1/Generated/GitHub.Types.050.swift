public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCopilotCodeReviewRunner: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHub.OrganizationCopilotCodeReviewRunner.RunnerType
        public var runnerLabels: [Swift.String]
        public var allowRepositoryCustomization: Bool
        public var configuredBy: GitHub.OrganizationCopilotCodeReviewRunner.ConfiguredBy
        public var runnerGroupName: Swift.String?

        public init(
            runnerType: GitHub.OrganizationCopilotCodeReviewRunner.RunnerType,
            runnerLabels: [Swift.String],
            allowRepositoryCustomization: Bool,
            configuredBy: GitHub.OrganizationCopilotCodeReviewRunner.ConfiguredBy,
            runnerGroupName: Swift.String? = nil
        ) {
            self.runnerType = runnerType
            self.runnerLabels = runnerLabels
            self.allowRepositoryCustomization = allowRepositoryCustomization
            self.configuredBy = configuredBy
            self.runnerGroupName = runnerGroupName
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewRunner.RunnerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "labeled": .labeled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .standard: "standard"
        case .labeled: "labeled"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewRunner.ConfiguredBy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "code_review": .codeReview
            case "coding_agent": .codingAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .codeReview: "code_review"
        case .codingAgent: "coding_agent"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationCopilotCodeReviewRunner {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}

extension GitHub.OrganizationCopilotCodeReviewRunner {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case codeReview
        case codingAgent
        case other(Swift.String)
    }
}
