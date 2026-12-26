public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var automations: GitHubContracts8.Agents.Automations { get }
            var repos: GitHubContracts8.Agents.Repos { get }
            var tasks: GitHubContracts8.Agents.Tasks { get }
        }
    }
}

extension GitHubContracts8.Agents: HTTP.Interface {}
