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

extension GitHubContracts4.Repos.Actions.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForkPrContributorApproval: ForkPrContributorApproval.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsForkPrContributorApproval
            func replace(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval: HTTP.Interface {}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "actions/permissions/fork-pr-contributor-approval"
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "actions/permissions/fork-pr-contributor-approval"
        HTTP.Body.json(GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace.self)
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval {
    public enum Request {}
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var approvalPolicy: GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace.ApprovalPolicy

        public init(approvalPolicy: GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace.ApprovalPolicy) {
            self.approvalPolicy = approvalPolicy
        }
    }
}

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace.ApprovalPolicy {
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

extension GitHubContracts4.Repos.Actions.Permissions.ForkPrContributorApproval.Request.Replace {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstTimeContributorsNewToGithub
        case firstTimeContributors
        case allExternalContributors
        case other(Swift.String)
    }
}
