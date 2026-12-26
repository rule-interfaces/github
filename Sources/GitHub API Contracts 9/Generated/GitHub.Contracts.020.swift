public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Actions.Oidc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customization: Customization.Interface, Sendable {
        public protocol Interface {
            var properties: GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization: HTTP.Interface {}
