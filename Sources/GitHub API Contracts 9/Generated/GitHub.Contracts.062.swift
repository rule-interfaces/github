public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installation: Installation.Interface, Sendable {
        public protocol Interface {
            var repositories: GitHubContracts9.Installation.Repositories { get }
            var token: GitHubContracts9.Installation.Token { get }
        }
    }
}

extension GitHubContracts9.Installation: HTTP.Interface {}
