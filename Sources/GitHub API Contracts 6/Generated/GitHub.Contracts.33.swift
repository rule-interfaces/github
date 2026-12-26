public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts6.Repos.Issues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependencies: Dependencies.Interface, Sendable {
        public protocol Interface {
            var blockedBy: GitHubContracts6.Repos.Issues.Dependencies.BlockedBy { get }
            var blocking: GitHubContracts6.Repos.Issues.Dependencies.Blocking { get }
        }
    }
}

extension GitHubContracts6.Repos.Issues.Dependencies: HTTP.Interface {}
