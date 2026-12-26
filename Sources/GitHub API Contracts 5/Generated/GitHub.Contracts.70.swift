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

extension GitHubContracts5.Repos.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentBranchPolicies: DeploymentBranchPolicies.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ query: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Reply.List
            func create(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                _ request: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, branchPolicyId: Int64) async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                environmentName: Swift.String,
                branchPolicyId: Int64,
                _ request: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Replace
            ) async throws(GitHub.Failure) -> GitHub.DeploymentBranchPolicy
            func delete(owner: Swift.String, repo: Swift.String, environmentName: Swift.String, branchPolicyId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment-branch-policies"
        HTTP.Query.form(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment-branch-policies"
        HTTP.Body.json(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment-branch-policies"
        \.branchPolicyId
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment-branch-policies"
        \.branchPolicyId
        HTTP.Body.json(GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Replace.self)
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "deployment-branch-policies"
        \.branchPolicyId
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies {
    public enum Request {}
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request {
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

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var type: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create.TypeValue?

        public init(name: Swift.String, type: GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create.TypeValue? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String

        public init(name: Swift.String) {
            self.name = name
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies {
    public enum Reply {}
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var branchPolicies: [GitHub.DeploymentBranchPolicy]

        public init(totalCount: Int64, branchPolicies: [GitHub.DeploymentBranchPolicy]) {
            self.totalCount = totalCount
            self.branchPolicies = branchPolicies
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.Environments.DeploymentBranchPolicies.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case other(Swift.String)
    }
}
