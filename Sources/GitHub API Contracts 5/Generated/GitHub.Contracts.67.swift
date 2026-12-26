public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DependencyGraph: DependencyGraph.Interface, Sendable {
        public protocol Interface {
            var compare: GitHubContracts5.Repos.DependencyGraph.Compare { get }
            var sbom: GitHubContracts5.Repos.DependencyGraph.Sbom { get }
            var snapshots: GitHubContracts5.Repos.DependencyGraph.Snapshots { get }
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph: HTTP.Interface {}
