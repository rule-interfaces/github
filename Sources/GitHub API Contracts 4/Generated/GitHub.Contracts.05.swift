public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var retentionLimit: GitHubContracts4.Repos.Actions.Cache.RetentionLimit { get }
            var storageLimit: GitHubContracts4.Repos.Actions.Cache.StorageLimit { get }
            var usage: GitHubContracts4.Repos.Actions.Cache.Usage { get }
        }
    }
}

extension GitHubContracts4.Repos.Actions.Cache: HTTP.Interface {}
