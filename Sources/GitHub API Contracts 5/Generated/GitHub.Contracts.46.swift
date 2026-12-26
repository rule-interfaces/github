public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Community: Community.Interface, Sendable {
        public protocol Interface {
            var profile: GitHubContracts5.Repos.Community.Profile { get }
        }
    }
}

extension GitHubContracts5.Repos.Community: HTTP.Interface {}
