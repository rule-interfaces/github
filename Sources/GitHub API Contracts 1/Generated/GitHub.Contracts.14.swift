public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs.Actions.Oidc.Customization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var repo: GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo { get }
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties: HTTP.Interface {}
