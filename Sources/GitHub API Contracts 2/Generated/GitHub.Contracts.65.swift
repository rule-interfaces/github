public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.InteractionLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pulls: Pulls.Interface, Sendable {
        public protocol Interface {
            var creationCap: GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap { get }
        }
    }
}

extension GitHubContracts2.Orgs.InteractionLimits.Pulls: HTTP.Interface {}
