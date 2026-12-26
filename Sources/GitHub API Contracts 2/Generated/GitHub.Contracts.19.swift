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

extension GitHubContracts2.Orgs.Copilot.CodeReview {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runner: Runner.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewRunner
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace) async throws(GitHub.Failure) -> GitHub.OrganizationCopilotCodeReviewRunner
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/code-review/runner"
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/code-review/runner"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace.RunnerType
        public var runnerLabels: [Swift.String]?
        public var runnerGroupName: Swift.String?
        public var allowRepositoryCustomization: Bool?

        public init(
            runnerType: GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace.RunnerType,
            runnerLabels: [Swift.String]? = nil,
            runnerGroupName: Swift.String? = nil,
            allowRepositoryCustomization: Bool? = nil
        ) {
            self.runnerType = runnerType
            self.runnerLabels = runnerLabels
            self.runnerGroupName = runnerGroupName
            self.allowRepositoryCustomization = allowRepositoryCustomization
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace.RunnerType {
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

extension GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Request.Replace {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}
