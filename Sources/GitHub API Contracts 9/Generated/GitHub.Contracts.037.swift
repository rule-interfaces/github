public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Enterprises.Copilot.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeReview: CodeReview.Interface, Sendable {
        public protocol Interface {
            func get(enterprise: Swift.String) async throws(GitHub.Failure) -> GitHub.EnterpriseCopilotCodeReviewPolicy
            func replace(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "copilot/policies/code-review"
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "enterprises"
        \.enterprise
        "copilot/policies/code-review"
        HTTP.Body.json(GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace.self)
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var policyState: GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace.PolicyState

        public init(policyState: GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace.PolicyState) {
            self.policyState = policyState
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace.PolicyState {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled_for_all_organizations": .enabledForAllOrganizations
            case "disabled_for_all_organizations": .disabledForAllOrganizations
            case "configured_by_organization_admins": .configuredByOrganizationAdmins
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabledForAllOrganizations: "enabled_for_all_organizations"
        case .disabledForAllOrganizations: "disabled_for_all_organizations"
        case .configuredByOrganizationAdmins: "configured_by_organization_admins"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Request.Replace {
    public enum PolicyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabledForAllOrganizations
        case disabledForAllOrganizations
        case configuredByOrganizationAdmins
        case other(Swift.String)
    }
}
