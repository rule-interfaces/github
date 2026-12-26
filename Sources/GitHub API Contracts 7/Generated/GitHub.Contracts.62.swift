public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos.Traffic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Popular: Popular.Interface, Sendable {
        public protocol Interface {
            var paths: GitHubContracts7.Repos.Traffic.Popular.Paths { get }
            var referrers: GitHubContracts7.Repos.Traffic.Popular.Referrers { get }
        }
    }
}

extension GitHubContracts7.Repos.Traffic.Popular: HTTP.Interface {}
