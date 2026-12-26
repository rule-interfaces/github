public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts2.Orgs.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copilot: Copilot.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, username: Swift.String) async throws(GitHub.Failure) -> GitHub.CopilotSeatDetails
        }
    }
}

extension GitHubContracts2.Orgs.Members.Copilot: HTTP.Interface {}

extension GitHubContracts2.Orgs.Members.Copilot.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "members"
        \.username
        "copilot"
    }
}
