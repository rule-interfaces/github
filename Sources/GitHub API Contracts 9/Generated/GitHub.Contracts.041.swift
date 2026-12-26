public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Enterprises.Copilot.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CopilotInTheCloud: CopilotInTheCloud.Interface, Sendable {
        public protocol Interface {
            var organizations: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations { get }
            func replace(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "enterprises"
        \.enterprise
        "copilot/policies/copilot_in_the_cloud"
        HTTP.Body.json(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace.self)
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var policyState: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace.PolicyState

        public init(policyState: GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace.PolicyState) {
            self.policyState = policyState
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace.PolicyState {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled_for_all_orgs": .enabledForAllOrgs
            case "disabled_for_all_orgs": .disabledForAllOrgs
            case "configured_by_org_admins": .configuredByOrgAdmins
            case "enabled_for_selected_orgs": .enabledForSelectedOrgs
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabledForAllOrgs: "enabled_for_all_orgs"
        case .disabledForAllOrgs: "disabled_for_all_orgs"
        case .configuredByOrgAdmins: "configured_by_org_admins"
        case .enabledForSelectedOrgs: "enabled_for_selected_orgs"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Request.Replace {
    public enum PolicyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabledForAllOrgs
        case disabledForAllOrgs
        case configuredByOrgAdmins
        case enabledForSelectedOrgs
        case other(Swift.String)
    }
}
