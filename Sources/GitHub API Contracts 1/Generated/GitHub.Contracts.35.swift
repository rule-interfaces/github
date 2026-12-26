public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts1.Orgs.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegistrationToken: RegistrationToken.Interface, Sendable {
        public protocol Interface {
            func create(org: Swift.String) async throws(GitHub.Failure) -> GitHub.AuthenticationToken
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.RegistrationToken: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Runners.RegistrationToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "actions/runners/registration-token"
    }
}
