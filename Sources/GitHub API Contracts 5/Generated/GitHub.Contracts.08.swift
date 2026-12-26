public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeQuality: CodeQuality.Interface, Sendable {
        public protocol Interface {
            var findings: GitHubContracts5.Repos.CodeQuality.Findings { get }
            var setup: GitHubContracts5.Repos.CodeQuality.Setup { get }
        }
    }
}

extension GitHubContracts5.Repos.CodeQuality: HTTP.Interface {}
