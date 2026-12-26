public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Enterprises {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var cache: GitHubContracts9.Enterprises.Actions.Cache { get }
            var oidc: GitHubContracts9.Enterprises.Actions.Oidc { get }
        }
    }
}

extension GitHubContracts9.Enterprises.Actions: HTTP.Interface {}
