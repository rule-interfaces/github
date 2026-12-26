public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseCopilotCodeReviewPolicy: Hashable, Sendable, JSON.Coded {
        public var policyState: GitHub.EnterpriseCopilotCodeReviewPolicy.PolicyState?

        public init(policyState: GitHub.EnterpriseCopilotCodeReviewPolicy.PolicyState? = nil) {
            self.policyState = policyState
        }
    }
}

extension GitHub.EnterpriseCopilotCodeReviewPolicy.PolicyState {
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

extension GitHub.EnterpriseCopilotCodeReviewPolicy {
    public enum PolicyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabledForAllOrganizations
        case disabledForAllOrganizations
        case configuredByOrganizationAdmins
        case other(Swift.String)
    }
}
