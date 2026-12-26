public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts9.Enterprises.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RepositoryAccess: RepositoryAccess.Interface, Sendable {
        public protocol Interface {
            var defaultLevel: GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel { get }
            func get(
                enterprise: Swift.String,
                _ query: GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.DependabotRepositoryAccessDetails
            func update(enterprise: Swift.String, _ request: GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.Update) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess: HTTP.Interface {}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "dependabot/repository-access"
        HTTP.Query.form(GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.GetQuery.self)
    }
}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "enterprises"
        \.enterprise
        "dependabot/repository-access"
        HTTP.Body.json(GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request.Update.self)
    }
}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var repositoryIdsToAdd: [Int64]?
        public var repositoryIdsToRemove: [Int64]?

        public init(repositoryIdsToAdd: [Int64]? = nil, repositoryIdsToRemove: [Int64]? = nil) {
            self.repositoryIdsToAdd = repositoryIdsToAdd
            self.repositoryIdsToRemove = repositoryIdsToRemove
        }
    }
}
