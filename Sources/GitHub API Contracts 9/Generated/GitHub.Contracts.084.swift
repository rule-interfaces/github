public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var retentionLimit: GitHubContracts9.Organizations.Actions.Cache.RetentionLimit { get }
            var storageLimit: GitHubContracts9.Organizations.Actions.Cache.StorageLimit { get }
        }
    }
}

extension GitHubContracts9.Organizations.Actions.Cache: HTTP.Interface {}
