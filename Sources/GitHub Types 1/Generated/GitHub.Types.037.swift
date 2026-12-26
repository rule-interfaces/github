public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsForkPrContributorApproval: Hashable, Sendable, JSON.Coded {
        public var approvalPolicy: GitHub.ActionsForkPrContributorApproval.ApprovalPolicy

        public init(approvalPolicy: GitHub.ActionsForkPrContributorApproval.ApprovalPolicy) {
            self.approvalPolicy = approvalPolicy
        }
    }
}

extension GitHub.ActionsForkPrContributorApproval.ApprovalPolicy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "first_time_contributors_new_to_github": .firstTimeContributorsNewToGithub
            case "first_time_contributors": .firstTimeContributors
            case "all_external_contributors": .allExternalContributors
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .firstTimeContributorsNewToGithub: "first_time_contributors_new_to_github"
        case .firstTimeContributors: "first_time_contributors"
        case .allExternalContributors: "all_external_contributors"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsForkPrContributorApproval {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstTimeContributorsNewToGithub
        case firstTimeContributors
        case allExternalContributors
        case other(Swift.String)
    }
}
