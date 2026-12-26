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

extension GitHubContracts1.Orgs.Actions.RunnerGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                runnerGroupId: Int64,
                _ query: GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Reply.List
            func replace(
                org: Swift.String,
                runnerGroupId: Int64,
                _ request: GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ReplaceOrgRunnerGroupIdRequest
            ) async throws(GitHub.Failure)
            func replace(org: Swift.String, runnerGroupId: Int64, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, runnerGroupId: Int64, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "repositories"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "repositories"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request.ReplaceOrgRunnerGroupIdRequest.self)
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/runner-groups"
        \.runnerGroupId
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgRunnerGroupIdRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Double
        public var repositories: [GitHub.MinimalRepository]

        public init(totalCount: Double, repositories: [GitHub.MinimalRepository]) {
            self.totalCount = totalCount
            self.repositories = repositories
        }
    }
}
