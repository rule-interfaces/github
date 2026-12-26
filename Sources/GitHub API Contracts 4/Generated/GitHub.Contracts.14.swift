public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            var customization: GitHubContracts4.Repos.Actions.Oidc.Customization { get }
        }
    }
}

extension GitHubContracts4.Repos.Actions.Oidc: HTTP.Interface {}
