public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RunnerGroups: RunnerGroups.Interface, Sendable {
        public protocol Interface {
            var hostedRunners: GitHubContracts1.Orgs.Actions.RunnerGroups.HostedRunners { get }
            var repositories: GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories { get }
            var runners: GitHubContracts1.Orgs.Actions.RunnerGroups.Runners { get }
            func list(org: Swift.String, _ query: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.RunnerGroups.Reply.List
            func create(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create) async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg
            func get(org: Swift.String, runnerGroupId: Int64) async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg
            func update(org: Swift.String, runnerGroupId: Int64, _ request: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update) async throws(GitHub.Failure) -> GitHub.RunnerGroupsOrg
            func delete(org: Swift.String, runnerGroupId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/runner-groups"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.RunnerGroups.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/runner-groups"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var visibleToRepository: Swift.String?

        public init(perPage: Int64? = nil, page: Int64? = nil, visibleToRepository: Swift.String? = nil) {
            self.perPage = perPage
            self.page = page
            self.visibleToRepository = visibleToRepository
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create.Visibility?
        public var selectedRepositoryIds: [Int64]?
        public var runners: [Int64]?
        public var allowsPublicRepositories: Bool?
        public var restrictedToWorkflows: Bool?
        public var selectedWorkflows: [Swift.String]?
        public var networkConfigurationId: Swift.String?

        public init(
            name: Swift.String,
            visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create.Visibility? = nil,
            selectedRepositoryIds: [Int64]? = nil,
            runners: [Int64]? = nil,
            allowsPublicRepositories: Bool? = nil,
            restrictedToWorkflows: Bool? = nil,
            selectedWorkflows: [Swift.String]? = nil,
            networkConfigurationId: Swift.String? = nil
        ) {
            self.name = name
            self.visibility = visibility
            self.selectedRepositoryIds = selectedRepositoryIds
            self.runners = runners
            self.allowsPublicRepositories = allowsPublicRepositories
            self.restrictedToWorkflows = restrictedToWorkflows
            self.selectedWorkflows = selectedWorkflows
            self.networkConfigurationId = networkConfigurationId
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update.Visibility?
        public var allowsPublicRepositories: Bool?
        public var restrictedToWorkflows: Bool?
        public var selectedWorkflows: [Swift.String]?
        public var networkConfigurationId: Swift.String?

        public init(
            name: Swift.String,
            visibility: GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update.Visibility? = nil,
            allowsPublicRepositories: Bool? = nil,
            restrictedToWorkflows: Bool? = nil,
            selectedWorkflows: [Swift.String]? = nil,
            networkConfigurationId: Swift.String? = nil
        ) {
            self.name = name
            self.visibility = visibility
            self.allowsPublicRepositories = allowsPublicRepositories
            self.restrictedToWorkflows = restrictedToWorkflows
            self.selectedWorkflows = selectedWorkflows
            self.networkConfigurationId = networkConfigurationId
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Double
        public var runnerGroups: [GitHub.RunnerGroupsOrg]

        public init(totalCount: Double, runnerGroups: [GitHub.RunnerGroupsOrg]) {
            self.totalCount = totalCount
            self.runnerGroups = runnerGroups
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "selected": .selected
            case "all": .all
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .selected: "selected"
        case .all: "all"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selected
        case all
        case `private`
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "selected": .selected
            case "all": .all
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .selected: "selected"
        case .all: "all"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selected
        case all
        case `private`
        case other(Swift.String)
    }
}
