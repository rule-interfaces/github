public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Reply.List
            func replace(org: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ReplaceOrgRequest) async throws(GitHub.Failure)
            func replace(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners/repositories"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners/repositories"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request.ReplaceOrgRequest.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners/repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/permissions/self-hosted-runners/repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request {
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

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var repositories: [GitHub.Repository]?

        public init(totalCount: Int64? = nil, repositories: [GitHub.Repository]? = nil) {
            self.totalCount = totalCount
            self.repositories = repositories
        }
    }
}
