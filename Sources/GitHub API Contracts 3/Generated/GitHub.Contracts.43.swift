public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts3.Orgs.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copilot: Copilot.Interface, Sendable {
        public protocol Interface {
            var customizations: GitHubContracts3.Orgs.Teams.Copilot.Customizations { get }
        }
    }
}

extension GitHubContracts3.Orgs.Teams.Copilot: HTTP.Interface {}
