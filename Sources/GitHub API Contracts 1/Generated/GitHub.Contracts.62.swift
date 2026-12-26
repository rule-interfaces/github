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

extension GitHubContracts1.Orgs.Attestations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                org: Swift.String,
                _ query: GitHubContracts1.Orgs.Attestations.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHubContracts1.Orgs.Attestations.Repositories.Reply.List]
        }
    }
}

extension GitHubContracts1.Orgs.Attestations.Repositories: HTTP.Interface {}

extension GitHubContracts1.Orgs.Attestations.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "attestations/repositories"
        HTTP.Query.form(GitHubContracts1.Orgs.Attestations.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts1.Orgs.Attestations.Repositories {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Attestations.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var predicateType: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil, predicateType: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
            self.predicateType = predicateType
        }
    }
}

extension GitHubContracts1.Orgs.Attestations.Repositories {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Attestations.Repositories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: Swift.String?

        public init(id: Int64? = nil, name: Swift.String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
