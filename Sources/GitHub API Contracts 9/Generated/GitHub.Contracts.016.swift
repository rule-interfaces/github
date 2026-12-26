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

extension GitHubContracts9.Enterprises.Actions.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StorageLimit: StorageLimit.Interface, Sendable {
        public protocol Interface {
            func get(enterprise: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsCacheStorageLimitForEnterprise
            func replace(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Cache.StorageLimit: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "actions/cache/storage-limit"
    }
}

extension GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "enterprises"
        \.enterprise
        "actions/cache/storage-limit"
        HTTP.Body.json(GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Request.Replace.self)
    }
}

extension GitHubContracts9.Enterprises.Actions.Cache.StorageLimit {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var maxCacheSizeGb: Int64?

        public init(maxCacheSizeGb: Int64? = nil) {
            self.maxCacheSizeGb = maxCacheSizeGb
        }
    }
}
