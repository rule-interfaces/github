public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts6.Repos.InteractionLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pulls: Pulls.Interface, Sendable {
        public protocol Interface {
            var bypassList: GitHubContracts6.Repos.InteractionLimits.Pulls.BypassList { get }
            var creationCap: GitHubContracts6.Repos.InteractionLimits.Pulls.CreationCap { get }
        }
    }
}

extension GitHubContracts6.Repos.InteractionLimits.Pulls: HTTP.Interface {}
