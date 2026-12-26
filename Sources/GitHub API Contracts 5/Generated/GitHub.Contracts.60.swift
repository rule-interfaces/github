public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updates: Updates.Interface, Sendable {
        public protocol Interface {
            var multiEcosystemGroups: GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups { get }
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.Dependabot.Updates.Request.Create
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.DependabotUpdateJob>
            func get(owner: Swift.String, repo: Swift.String, updateJobId: Int64) async throws(GitHub.Failure) -> GitHub.DependabotUpdateJob
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Updates: HTTP.Interface {}

extension GitHubContracts5.Repos.Dependabot.Updates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "dependabot/updates"
        HTTP.Body.json(GitHubContracts5.Repos.Dependabot.Updates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.DependabotUpdateJob.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.DependabotUpdateJob.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.Dependabot.Updates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependabot/updates"
        \.updateJobId
    }
}

extension GitHubContracts5.Repos.Dependabot.Updates {
    public enum Request {}
}

extension GitHubContracts5.Repos.Dependabot.Updates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var packageEcosystem: Swift.String
        public var directory: Swift.String
        public var targetBranch: Swift.String?

        public init(packageEcosystem: Swift.String, directory: Swift.String, targetBranch: Swift.String? = nil) {
            self.packageEcosystem = packageEcosystem
            self.directory = directory
            self.targetBranch = targetBranch
        }
    }
}
