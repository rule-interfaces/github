public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var retentionLimit: GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit { get }
            var storageLimit: GitHubContracts9.Enterprises.Actions.Cache.StorageLimit { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Cache: HTTP.Interface {}
