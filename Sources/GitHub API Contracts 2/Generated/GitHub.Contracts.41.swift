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

extension GitHubContracts2.Orgs.Dependabot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RepositoryAccess: RepositoryAccess.Interface, Sendable {
        public protocol Interface {
            var defaultLevel: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel { get }
            func get(org: Swift.String, _ query: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.DependabotRepositoryAccessDetails
            func update(org: Swift.String, _ request: GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.Update) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess: HTTP.Interface {}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "dependabot/repository-access"
        HTTP.Query.form(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.GetQuery.self)
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "dependabot/repository-access"
        HTTP.Body.json(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request.Update.self)
    }
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request {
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

extension GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Request {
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
