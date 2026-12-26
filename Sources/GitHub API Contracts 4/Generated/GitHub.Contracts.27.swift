public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateJitconfig: GenerateJitconfig.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Reply.Create
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runners/generate-jitconfig"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var runnerGroupId: Int64
        public var labels: [Swift.String]
        public var workFolder: Swift.String?

        public init(name: Swift.String, runnerGroupId: Int64, labels: [Swift.String], workFolder: Swift.String? = nil) {
            self.name = name
            self.runnerGroupId = runnerGroupId
            self.labels = labels
            self.workFolder = workFolder
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Actions.Runners.GenerateJitconfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var runner: GitHub.Runner
        public var encodedJitConfig: Swift.String

        public init(runner: GitHub.Runner, encodedJitConfig: Swift.String) {
            self.runner = runner
            self.encodedJitConfig = encodedJitConfig
        }
    }
}
