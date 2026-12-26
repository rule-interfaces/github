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

extension GitHubContracts4.Repos.Actions.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionLimit: RetentionLimit.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsCacheRetentionLimitForRepository
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Cache.RetentionLimit: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/cache/retention-limit"
    }
}

extension GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/cache/retention-limit"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Cache.RetentionLimit {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Cache.RetentionLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var maxCacheRetentionDays: Int64?

        public init(maxCacheRetentionDays: Int64? = nil) {
            self.maxCacheRetentionDays = maxCacheRetentionDays
        }
    }
}
