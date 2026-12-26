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
    public struct StorageLimit: StorageLimit.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsCacheStorageLimitForRepository
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Cache.StorageLimit.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Cache.StorageLimit: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Cache.StorageLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/cache/storage-limit"
    }
}

extension GitHubContracts4.Repos.Actions.Cache.StorageLimit.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/cache/storage-limit"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Cache.StorageLimit.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Cache.StorageLimit {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Cache.StorageLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var maxCacheSizeGb: Int64?

        public init(maxCacheSizeGb: Int64? = nil) {
            self.maxCacheSizeGb = maxCacheSizeGb
        }
    }
}
