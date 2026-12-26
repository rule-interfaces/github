public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotRunnerSettings: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHub.DependabotRunnerSettings.RunnerType
        public var runnerLabels: [Swift.String]
        public var runnerGroup: Swift.String?

        public init(runnerType: GitHub.DependabotRunnerSettings.RunnerType, runnerLabels: [Swift.String], runnerGroup: Swift.String? = nil) {
            self.runnerType = runnerType
            self.runnerLabels = runnerLabels
            self.runnerGroup = runnerGroup
        }
    }
}

extension GitHub.DependabotRunnerSettings.RunnerType {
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

extension GitHub.DependabotRunnerSettings {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case other(Swift.String)
    }
}
