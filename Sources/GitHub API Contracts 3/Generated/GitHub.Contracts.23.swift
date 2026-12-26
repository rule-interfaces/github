public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var installations: GitHubContracts3.Orgs.Properties.Installations { get }
            var schema: GitHubContracts3.Orgs.Properties.Schema { get }
            var values: GitHubContracts3.Orgs.Properties.Values { get }
        }
    }
}

extension GitHubContracts3.Orgs.Properties: HTTP.Interface {}
