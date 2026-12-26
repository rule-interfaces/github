public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var codeFrequency: GitHubContracts7.Repos.Stats.CodeFrequency { get }
            var commitActivity: GitHubContracts7.Repos.Stats.CommitActivity { get }
            var contributors: GitHubContracts7.Repos.Stats.Contributors { get }
            var participation: GitHubContracts7.Repos.Stats.Participation { get }
            var punchCard: GitHubContracts7.Repos.Stats.PunchCard { get }
        }
    }
}

extension GitHubContracts7.Repos.Stats: HTTP.Interface {}
