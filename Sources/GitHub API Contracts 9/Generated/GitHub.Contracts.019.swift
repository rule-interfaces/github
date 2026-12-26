public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var repo: GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties: HTTP.Interface {}
