public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts8.Agents.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pulls: Pulls.Interface, Sendable {
        public protocol Interface {
            var agentMerge: GitHubContracts8.Agents.Repos.Pulls.AgentMerge { get }
        }
    }
}

extension GitHubContracts8.Agents.Repos.Pulls: HTTP.Interface {}
