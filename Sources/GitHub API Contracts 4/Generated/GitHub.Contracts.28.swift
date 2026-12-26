public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts4.Repos.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegistrationToken: RegistrationToken.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.AuthenticationToken
        }
    }
}

extension GitHubContracts4.Repos.Actions.Runners.RegistrationToken: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Runners.RegistrationToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "actions/runners/registration-token"
    }
}
