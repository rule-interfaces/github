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

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codespaces: Codespaces.Interface, Sendable {
        public protocol Interface {
            var access: GitHubContracts2.Orgs.Codespaces.Access { get }
            var secrets: GitHubContracts2.Orgs.Codespaces.Secrets { get }
            func list(org: Swift.String, _ query: GitHubContracts2.Orgs.Codespaces.Request.ListQuery) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Codespaces.Reply.List
        }
    }
}

extension GitHubContracts2.Orgs.Codespaces: HTTP.Interface {}

extension GitHubContracts2.Orgs.Codespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "codespaces"
        HTTP.Query.form(GitHubContracts2.Orgs.Codespaces.Request.ListQuery.self)
    }
}

extension GitHubContracts2.Orgs.Codespaces {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Codespaces.Request {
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

extension GitHubContracts2.Orgs.Codespaces {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Codespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var codespaces: [GitHub.Codespace]

        public init(totalCount: Int64, codespaces: [GitHub.Codespace]) {
            self.totalCount = totalCount
            self.codespaces = codespaces
        }
    }
}
