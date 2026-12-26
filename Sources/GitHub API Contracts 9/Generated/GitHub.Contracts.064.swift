public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Licenses: Licenses.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GitHubContracts9.Licenses.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.LicenseSimple]
            func get(license: Swift.String) async throws(GitHub.Failure) -> GitHub.License
        }
    }
}

extension GitHubContracts9.Licenses: HTTP.Interface {}

extension GitHubContracts9.Licenses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "licenses"
        HTTP.Query.form(GitHubContracts9.Licenses.Request.ListQuery.self)
    }
}

extension GitHubContracts9.Licenses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "licenses"
        \.license
    }
}

extension GitHubContracts9.Licenses {
    public enum Request {}
}

extension GitHubContracts9.Licenses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var featured: Bool?
        public var perPage: Int64?
        public var page: Int64?

        public init(featured: Bool? = nil, perPage: Int64? = nil, page: Int64? = nil) {
            self.featured = featured
            self.perPage = perPage
            self.page = page
        }
    }
}
