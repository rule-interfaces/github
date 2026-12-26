public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codeowners: Codeowners.Interface, Sendable {
        public protocol Interface {
            var errors: GitHubContracts5.Repos.Codeowners.Errors { get }
        }
    }
}

extension GitHubContracts5.Repos.Codeowners: HTTP.Interface {}
