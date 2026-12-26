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

extension GitHubContracts3.Orgs.Settings.ImmutableReleases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Reply.List
            func replace(org: Swift.String, _ request: GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ReplaceOrgRequest) async throws(GitHub.Failure)
            func replace(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories: HTTP.Interface {}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "settings/immutable-releases/repositories"
        HTTP.Query.form(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "settings/immutable-releases/repositories"
        HTTP.Body.json(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request.ReplaceOrgRequest.self)
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "settings/immutable-releases/repositories"
        \.repositoryId
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "settings/immutable-releases/repositories"
        \.repositoryId
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request {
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

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Reply {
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
