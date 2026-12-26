public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gitignore: Gitignore.Interface, Sendable {
        public protocol Interface {
            var templates: GitHubContracts9.Gitignore.Templates { get }
        }
    }
}

extension GitHubContracts9.Gitignore: HTTP.Interface {}
