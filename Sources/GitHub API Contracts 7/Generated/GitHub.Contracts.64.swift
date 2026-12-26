public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Traffic: Traffic.Interface, Sendable {
        public protocol Interface {
            var clones: GitHubContracts7.Repos.Traffic.Clones { get }
            var popular: GitHubContracts7.Repos.Traffic.Popular { get }
            var views: GitHubContracts7.Repos.Traffic.Views { get }
        }
    }
}

extension GitHubContracts7.Repos.Traffic: HTTP.Interface {}
