public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var values: GitHubContracts7.Repos.Properties.Values { get }
        }
    }
}

extension GitHubContracts7.Repos.Properties: HTTP.Interface {}
