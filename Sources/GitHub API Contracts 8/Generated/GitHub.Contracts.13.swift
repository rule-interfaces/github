public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts8.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            var automationTags: GitHubContracts8.Agents.Repos.AutomationTags { get }
            var automations: GitHubContracts8.Agents.Repos.Automations { get }
            var pulls: GitHubContracts8.Agents.Repos.Pulls { get }
            var tasks: GitHubContracts8.Agents.Repos.Tasks { get }
        }
    }
}

extension GitHubContracts8.Agents.Repos: HTTP.Interface {}
