public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var deploymentBranchPolicies: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies { get }
            var deploymentProtectionRules: GitHubContracts5.Repos.Environments.DeploymentProtectionRules { get }
            var secrets: GitHubContracts5.Repos.Environments.Secrets { get }
            var variables: GitHubContracts5.Repos.Environments.Variables { get }
            func list(
                owner: Swift.String,
                repo: Swift.String,
                _ query: GitHubContracts5.Repos.Environments.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.Reply.List
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String) async throws(GitHub.Failure) -> GitHub.Environment
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ request: GitHubContracts5.Repos.Environments.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.Environment
            func delete(owner: Swift.String, repo: Swift.String, environmentName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Environments: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        HTTP.Query.form(GitHubContracts5.Repos.Environments.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
    }
}

extension GitHubContracts5.Repos.Environments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        HTTP.Body.json(GitHubContracts5.Repos.Environments.Request.Replace.self)
    }
}

extension GitHubContracts5.Repos.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
    }
}

extension GitHubContracts5.Repos.Environments {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts5.Repos.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var waitTimer: Int64?
        public var preventSelfReview: Bool?
        public var reviewers: [GitHubContracts5.Repos.Environments.Request.Replace.Reviewers]?
        public var deploymentBranchPolicy: GitHub.DeploymentBranchPolicySettings?

        public init(
            waitTimer: Int64? = nil,
            preventSelfReview: Bool? = nil,
            reviewers: [GitHubContracts5.Repos.Environments.Request.Replace.Reviewers]? = nil,
            deploymentBranchPolicy: GitHub.DeploymentBranchPolicySettings? = nil
        ) {
            self.waitTimer = waitTimer
            self.preventSelfReview = preventSelfReview
            self.reviewers = reviewers
            self.deploymentBranchPolicy = deploymentBranchPolicy
        }
    }
}

extension GitHubContracts5.Repos.Environments {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var environments: [GitHub.Environment]?

        public init(totalCount: Int64? = nil, environments: [GitHub.Environment]? = nil) {
            self.totalCount = totalCount
            self.environments = environments
        }
    }
}

extension GitHubContracts5.Repos.Environments.Request.Replace.Reviewers.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "User": .user
            case "Team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .user: "User"
        case .team: "Team"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Environments.Request.Replace.Reviewers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.Environments.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reviewers: Hashable, Sendable, JSON.Coded {
        public var type: GitHubContracts5.Repos.Environments.Request.Replace.Reviewers.TypeValue?
        public var id: Int64?

        public init(type: GitHubContracts5.Repos.Environments.Request.Replace.Reviewers.TypeValue? = nil, id: Int64? = nil) {
            self.type = type
            self.id = id
        }
    }
}
