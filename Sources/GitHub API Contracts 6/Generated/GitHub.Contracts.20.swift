public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts6.Repos.InteractionLimits.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreationCap: CreationCap.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply.Get
            func update(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply.Update
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap: HTTP.Interface {}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "interaction-limits/pulls/creation-cap"
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "interaction-limits/pulls/creation-cap"
        HTTP.Body.json(GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Request.Update.self)
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap {
    public enum Request {}
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxOpenPullRequests: Int64?
        public var includeDrafts: Bool?

        public init(enabled: Bool, maxOpenPullRequests: Int64? = nil, includeDrafts: Bool? = nil) {
            self.enabled = enabled
            self.maxOpenPullRequests = maxOpenPullRequests
            self.includeDrafts = includeDrafts
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap {
    public enum Reply {}
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxOpenPullRequests: Int64
        public var includeDrafts: Bool

        public init(enabled: Bool, maxOpenPullRequests: Int64, includeDrafts: Bool) {
            self.enabled = enabled
            self.maxOpenPullRequests = maxOpenPullRequests
            self.includeDrafts = includeDrafts
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxOpenPullRequests: Int64
        public var includeDrafts: Bool

        public init(enabled: Bool, maxOpenPullRequests: Int64, includeDrafts: Bool) {
            self.enabled = enabled
            self.maxOpenPullRequests = maxOpenPullRequests
            self.includeDrafts = includeDrafts
        }
    }
}
