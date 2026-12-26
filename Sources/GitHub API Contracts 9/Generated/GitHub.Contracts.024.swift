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

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func list(
                enterprise: Swift.String,
                configurationId: Int64,
                _ query: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.CodeSecurityConfigurationRepositories]
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories: HTTP.Interface {}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
        "repositories"
        HTTP.Query.form(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var status: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil, status: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
            self.status = status
        }
    }
}
