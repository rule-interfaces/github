public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts4.Repos.Actions.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customization: Customization.Interface, Sendable {
        public protocol Interface {
            var sub: GitHubContracts4.Repos.Actions.Oidc.Customization.Sub { get }
        }
    }
}

extension GitHubContracts4.Repos.Actions.Oidc.Customization: HTTP.Interface {}
