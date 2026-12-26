public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User.Codespaces.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(secretName: Swift.String) async throws(GitHub.Failure) -> GitHubContracts10.User.Codespaces.Secrets.Repositories.Reply.List
            func replace(secretName: Swift.String, _ request: GitHubContracts10.User.Codespaces.Secrets.Repositories.Request.ReplaceSecretNameRequest) async throws(GitHub.Failure)
            func replace(secretName: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
            func delete(secretName: Swift.String, repositoryId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories: HTTP.Interface {}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/codespaces/secrets"
        \.secretName
        "repositories"
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/codespaces/secrets"
        \.secretName
        "repositories"
        HTTP.Body.json(GitHubContracts10.User.Codespaces.Secrets.Repositories.Request.ReplaceSecretNameRequest.self)
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRepositoryId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user/codespaces/secrets"
        \.secretName
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/codespaces/secrets"
        \.secretName
        "repositories"
        \.repositoryId
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories {
    public enum Request {}
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceSecretNameRequest: Hashable, Sendable, JSON.Coded {
        public var selectedRepositoryIds: [Int64]

        public init(selectedRepositoryIds: [Int64]) {
            self.selectedRepositoryIds = selectedRepositoryIds
        }
    }
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories {
    public enum Reply {}
}

extension GitHubContracts10.User.Codespaces.Secrets.Repositories.Reply {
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
