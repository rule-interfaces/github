public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String, runnerId: Int64) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.List
            func create(
                org: Swift.String,
                runnerId: Int64,
                _ request: GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.Create
            func replace(
                org: Swift.String,
                runnerId: Int64,
                _ request: GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.Replace
            func delete(org: Swift.String, runnerId: Int64) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.DeleteOrgRunnerId
            func delete(org: Swift.String, runnerId: Int64, name: Swift.String) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Runners.Labels.Reply.DeleteOrgRunnerIdName
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/actions/runners/deprecations/{}")
        "orgs"
        \.org
        "actions/runners"
        \.runnerId
        "labels"
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/runners"
        \.runnerId
        "labels"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Create.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/runners"
        \.runnerId
        "labels"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Runners.Labels.Request.Replace.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/runners"
        \.runnerId
        "labels"
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerIdName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/runners"
        \.runnerId
        "labels"
        \.name
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [Swift.String]

        public init(labels: [Swift.String]) {
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [Swift.String]

        public init(labels: [Swift.String]) {
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrgRunnerId: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrgRunnerIdName: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}
