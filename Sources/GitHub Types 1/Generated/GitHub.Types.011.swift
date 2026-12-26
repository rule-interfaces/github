public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningDefaultSetupOptions: Hashable, Sendable, JSON.Coded {
        public var runnerType: GitHub.CodeScanningDefaultSetupOptions.RunnerType?
        public var runnerLabel: Swift.String?

        public init(runnerType: GitHub.CodeScanningDefaultSetupOptions.RunnerType? = nil, runnerLabel: Swift.String? = nil) {
            self.runnerType = runnerType
            self.runnerLabel = runnerLabel
        }
    }
}

extension GitHub.CodeScanningDefaultSetupOptions.RunnerType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "labeled": .labeled
            case "not_set": .notSet
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .standard: "standard"
        case .labeled: "labeled"
        case .notSet: "not_set"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningDefaultSetupOptions {
    public enum RunnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case labeled
        case notSet
        case other(Swift.String)
    }
}
