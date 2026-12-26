public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImmutableReleasesOrganizationSettings: Hashable, Sendable, JSON.Coded {
        public var enforcedRepositories: GitHub.ImmutableReleasesOrganizationSettings.EnforcedRepositories
        public var selectedRepositoriesUrl: Swift.String?

        public init(enforcedRepositories: GitHub.ImmutableReleasesOrganizationSettings.EnforcedRepositories, selectedRepositoriesUrl: Swift.String? = nil) {
            self.enforcedRepositories = enforcedRepositories
            self.selectedRepositoriesUrl = selectedRepositoriesUrl
        }
    }
}

extension GitHub.ImmutableReleasesOrganizationSettings.EnforcedRepositories {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.ImmutableReleasesOrganizationSettings {
    public enum EnforcedRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(Swift.String)
    }
}
