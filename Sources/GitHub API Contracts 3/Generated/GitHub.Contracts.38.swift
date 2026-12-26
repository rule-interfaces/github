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

extension GitHubContracts3.Orgs.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImmutableReleases: ImmutableReleases.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.ImmutableReleasesOrganizationSettings
            func replace(org: Swift.String, _ request: GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases: HTTP.Interface {}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "settings/immutable-releases"
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "settings/immutable-releases"
        HTTP.Body.json(GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace.self)
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enforcedRepositories: GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace.EnforcedRepositories
        public var selectedRepositoryIds: [Int64]?

        public init(enforcedRepositories: GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace.EnforcedRepositories, selectedRepositoryIds: [Int64]? = nil) {
            self.enforcedRepositories = enforcedRepositories
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace.EnforcedRepositories {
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

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Request.Replace {
    public enum EnforcedRepositories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(Swift.String)
    }
}
