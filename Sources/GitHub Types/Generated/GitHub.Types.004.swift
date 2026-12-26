public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotRepositoryAccessDetails: Hashable, Sendable, JSON.Coded {
        public var defaultLevel: GitHub.DependabotRepositoryAccessDetails.DefaultLevel?
        public var accessibleRepositories: [GitHub.NullableSimpleRepository?]?

        public init(defaultLevel: GitHub.DependabotRepositoryAccessDetails.DefaultLevel? = nil, accessibleRepositories: [GitHub.NullableSimpleRepository?]? = nil) {
            self.defaultLevel = defaultLevel
            self.accessibleRepositories = accessibleRepositories
        }
    }
}

extension GitHub.DependabotRepositoryAccessDetails.DefaultLevel {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`public`: "public"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension GitHub.DependabotRepositoryAccessDetails {
    public enum DefaultLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(Swift.String)
    }
}
