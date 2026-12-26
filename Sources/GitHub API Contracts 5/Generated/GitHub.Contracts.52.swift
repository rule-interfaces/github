public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.Copilot.CodeReview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositoryCopilotCodeReviewSettings
            func update(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.RepositoryCopilotCodeReviewSettings
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings: HTTP.Interface {}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "copilot/code-review/settings"
    }
}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "copilot/code-review/settings"
        HTTP.Body.json(GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings {
    public enum Request {}
}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var reviewEffort: Swift.String?
        public var severityFilter: GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update.SeverityFilter?
        public var customInstructionsEnabled: Bool?
        public var mcpEnabled: Bool?
        public var crossRepoContextEnabled: Bool?

        public init(
            reviewEffort: Swift.String? = nil,
            severityFilter: GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update.SeverityFilter? = nil,
            customInstructionsEnabled: Bool? = nil,
            mcpEnabled: Bool? = nil,
            crossRepoContextEnabled: Bool? = nil
        ) {
            self.reviewEffort = reviewEffort
            self.severityFilter = severityFilter
            self.customInstructionsEnabled = customInstructionsEnabled
            self.mcpEnabled = mcpEnabled
            self.crossRepoContextEnabled = crossRepoContextEnabled
        }
    }
}

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update.SeverityFilter {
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

extension GitHubContracts5.Repos.Copilot.CodeReview.Settings.Request.Update {
    public enum SeverityFilter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noFilter
        case low
        case lowAndMedium
        case other(Swift.String)
    }
}
