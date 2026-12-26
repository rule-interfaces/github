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

extension GitHubContracts5.Repos.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RunnerSettings: RunnerSettings.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.DependabotRunnerSettings
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.DependabotRunnerSettings
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings: HTTP.Interface {}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependabot/runner-settings"
    }
}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "dependabot/runner-settings"
        HTTP.Body.json(GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace.self)
    }
}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings {
    public enum Request {}
}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace.RunnerType
        public var runnerLabels: [Swift.String]?
        public var runnerGroup: Swift.String?

        public init(runnerType: GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace.RunnerType, runnerLabels: [Swift.String]? = nil, runnerGroup: Swift.String? = nil) {
            self.runnerType = runnerType
            self.runnerLabels = runnerLabels
            self.runnerGroup = runnerGroup
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace.RunnerType {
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

extension GitHubContracts5.Repos.Dependabot.RunnerSettings.Request.Replace {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}
