public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            var customization: GitHubContracts1.Orgs.Actions.Oidc.Customization { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc: HTTP.Interface {}
