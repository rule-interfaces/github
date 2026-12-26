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

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Reply.List
            func replace(org: Swift.String, _ request: GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ReplaceOrgRequest) async throws(GitHub.Failure)
            func replace(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "copilot/coding-agent/permissions/repositories"
        HTTP.Query.form(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/coding-agent/permissions/repositories"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request.ReplaceOrgRequest.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "copilot/coding-agent/permissions/repositories"
        \.repositoryId
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "copilot/coding-agent/permissions/repositories"
        \.repositoryId
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request {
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

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var repositories: [GitHub.MinimalRepository]

        public init(totalCount: Int64, repositories: [GitHub.MinimalRepository]) {
            self.totalCount = totalCount
            self.repositories = repositories
        }
    }
}
