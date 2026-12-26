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

extension GitHubContracts1.Orgs.Actions.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                secretName: Swift.String,
                _ query: GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Actions.Secrets.Repositories.Reply.List
            func replace(org: Swift.String, secretName: Swift.String, _ request: GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request.ReplaceOrgSecretNameRequest) async throws(GitHub.Failure)
            func replace(org: Swift.String, secretName: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(org: Swift.String, secretName: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories: HTTP.Interface {}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "actions/secrets"
        \.secretName
        "repositories"
        HTTP.Query.form(GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/secrets"
        \.secretName
        "repositories"
        HTTP.Body.json(GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request.ReplaceOrgSecretNameRequest.self)
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "orgs"
        \.org
        "actions/secrets"
        \.secretName
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "actions/secrets"
        \.secretName
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request {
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

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceOrgSecretNameRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Actions.Secrets.Repositories.Reply {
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
