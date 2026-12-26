public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodingAgent: CodingAgent.Interface, Sendable {
        public protocol Interface {
            var permissions: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions { get }
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent: HTTP.Interface {}
