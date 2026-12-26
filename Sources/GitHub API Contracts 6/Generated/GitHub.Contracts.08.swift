public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts6.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Git: Git.Interface, Sendable {
        public protocol Interface {
            var blobs: GitHubContracts6.Repos.Git.Blobs { get }
            var commits: GitHubContracts6.Repos.Git.Commits { get }
            var matchingRefs: GitHubContracts6.Repos.Git.MatchingRefs { get }
            var ref: GitHubContracts6.Repos.Git.Ref { get }
            var refs: GitHubContracts6.Repos.Git.Refs { get }
            var tags: GitHubContracts6.Repos.Git.Tags { get }
            var trees: GitHubContracts6.Repos.Git.Trees { get }
        }
    }
}

extension GitHubContracts6.Repos.Git: HTTP.Interface {}
