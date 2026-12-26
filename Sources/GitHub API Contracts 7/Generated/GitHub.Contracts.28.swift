public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var branches: GitHubContracts7.Repos.Rules.Branches { get }
        }
    }
}

extension GitHubContracts7.Repos.Rules: HTTP.Interface {}
