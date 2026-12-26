public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Actions.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customization: Customization.Interface, Sendable {
        public protocol Interface {
            var properties: GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties { get }
            var sub: GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization: HTTP.Interface {}
