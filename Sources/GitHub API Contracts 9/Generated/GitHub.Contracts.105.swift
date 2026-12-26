public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var code: GitHubContracts9.Search.Code { get }
            var commits: GitHubContracts9.Search.Commits { get }
            var issues: GitHubContracts9.Search.Issues { get }
            var labels: GitHubContracts9.Search.Labels { get }
            var repositories: GitHubContracts9.Search.Repositories { get }
            var topics: GitHubContracts9.Search.Topics { get }
            var users: GitHubContracts9.Search.Users { get }
        }
    }
}

extension GitHubContracts9.Search: HTTP.Interface {}
