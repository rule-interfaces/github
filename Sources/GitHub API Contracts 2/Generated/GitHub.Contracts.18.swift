public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts2.Orgs.Copilot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var seats: GitHubContracts2.Orgs.Copilot.Billing.Seats { get }
            var selectedTeams: GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams { get }
            var selectedUsers: GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers { get }
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.CopilotOrganizationDetails
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.Billing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/billing"
    }
}
