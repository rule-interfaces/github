public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var usage: GitHubContracts1.Orgs.Actions.Cache.Usage { get }
            var usageByRepository: GitHubContracts1.Orgs.Actions.Cache.UsageByRepository { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Cache: HTTP.Interface {}
