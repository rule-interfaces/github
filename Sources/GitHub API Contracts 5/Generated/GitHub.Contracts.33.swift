public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.Collaborators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permission: Permission.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, username: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositoryCollaboratorPermission
        }
    }
}

extension GitHubContracts5.Repos.Collaborators.Permission: HTTP.Interface {}

extension GitHubContracts5.Repos.Collaborators.Permission.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "collaborators"
        \.username
        "permission"
    }
}
