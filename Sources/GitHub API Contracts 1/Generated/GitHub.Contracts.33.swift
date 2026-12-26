public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts1.Orgs.Actions.Runners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downloads: Downloads.Interface, Sendable {
        public protocol Interface {
            func list(org: Swift.String) async throws(GitHub.Failure) -> [GitHub.RunnerApplication]
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Runners.Downloads: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Runners.Downloads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/runners/downloads"
    }
}
