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

extension GitHubContracts4.Repos.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labels: Labels.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String, runnerId: Int64) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.List
            func create(
                owner: Swift.String,
                repo: Swift.String,
                runnerId: Int64,
                _ request: GitHubContracts4.Repos.Actions.Runners.Labels.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.Create
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                runnerId: Int64,
                _ request: GitHubContracts4.Repos.Actions.Runners.Labels.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.Replace
            func delete(owner: Swift.String, repo: Swift.String, runnerId: Int64) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.DeleteOwnerRepoRunnerId
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                runnerId: Int64,
                name: Swift.String
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.Labels.Reply.DeleteOwnerRepoRunnerIdName
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runners.Labels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("repos/{}/{}/actions/runners/deprecations/{}")
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
        "labels"
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
        "labels"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runners.Labels.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
        "labels"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runners.Labels.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
        "labels"
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.DeleteOwnerRepoRunnerIdName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "actions/runners"
        \.runnerId
        "labels"
        \.name
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [Swift.String]

        public init(labels: [Swift.String]) {
            self.labels = labels
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [Swift.String]

        public init(labels: [Swift.String]) {
            self.labels = labels
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Reply {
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

extension GitHubContracts4.Repos.Actions.Runners.Labels.Reply {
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

extension GitHubContracts4.Repos.Actions.Runners.Labels.Reply {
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

extension GitHubContracts4.Repos.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOwnerRepoRunnerId: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.Labels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOwnerRepoRunnerIdName: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var labels: [GitHub.RunnerLabel]

        public init(totalCount: Int64, labels: [GitHub.RunnerLabel]) {
            self.totalCount = totalCount
            self.labels = labels
        }
    }
}
