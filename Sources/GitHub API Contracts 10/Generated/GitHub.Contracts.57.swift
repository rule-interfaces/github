public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts10.Users.Docker {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conflicts: Conflicts.Interface, Sendable {
        public protocol Interface {
            func list(username: Swift.String) async throws(GitHub.Failure) -> [GitHub.Package]
        }
    }
}

extension GitHubContracts10.Users.Docker.Conflicts: HTTP.Interface {}

extension GitHubContracts10.Users.Docker.Conflicts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "docker/conflicts"
    }
}
