public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var grant: GitHubContracts9.Applications.Grant { get }
            var token: GitHubContracts9.Applications.Token { get }
        }
    }
}

extension GitHubContracts9.Applications: HTTP.Interface {}
