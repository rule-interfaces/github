public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var secrets: GitHubContracts1.Orgs.Agents.Secrets { get }
            var variables: GitHubContracts1.Orgs.Agents.Variables { get }
        }
    }
}

extension GitHubContracts1.Orgs.Agents: HTTP.Interface {}
