public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.InteractionLimits.Pulls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreationCap: CreationCap.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply.Get
            func update(
                org: Swift.String,
                _ request: GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Request.Update
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply.Update
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap: HTTP.Interface {}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "interaction-limits/pulls/creation-cap"
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "interaction-limits/pulls/creation-cap"
        HTTP.Body.json(GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Request.Update.self)
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap {
    public enum Request {}
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Request {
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

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply {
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

extension GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Reply {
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
