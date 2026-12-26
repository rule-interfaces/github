public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var organizationSecrets: GitHubContracts4.Repos.Agents.OrganizationSecrets { get }
            var organizationVariables: GitHubContracts4.Repos.Agents.OrganizationVariables { get }
            var secrets: GitHubContracts4.Repos.Agents.Secrets { get }
            var variables: GitHubContracts4.Repos.Agents.Variables { get }
        }
    }
}

extension GitHubContracts4.Repos.Agents: HTTP.Interface {}
