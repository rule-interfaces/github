public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfHostedRunnersSettings: Hashable, Sendable, JSON.Coded {
        public var enabledRepositories: GitHub.SelfHostedRunnersSettings.EnabledRepositories
        public var selectedRepositoriesUrl: Swift.String?

        public init(enabledRepositories: GitHub.SelfHostedRunnersSettings.EnabledRepositories, selectedRepositoriesUrl: Swift.String? = nil) {
            self.enabledRepositories = enabledRepositories
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
        }
    }
}

extension GitHub.SelfHostedRunnersSettings.EnabledRepositories {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHub.SelfHostedRunnersSettings {
    public enum EnabledRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(Swift.String)
    }
}
