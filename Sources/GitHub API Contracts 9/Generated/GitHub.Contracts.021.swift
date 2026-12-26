public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            var customization: GitHubContracts9.Enterprises.Actions.Oidc.Customization { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc: HTTP.Interface {}
