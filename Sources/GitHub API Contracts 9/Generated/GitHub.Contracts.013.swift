public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var revoke: GitHubContracts9.Credentials.Revoke { get }
        }
    }
}

extension GitHubContracts9.Credentials: HTTP.Interface {}
