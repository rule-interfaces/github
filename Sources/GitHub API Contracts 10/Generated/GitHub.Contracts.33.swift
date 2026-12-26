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

extension GitHubContracts10.User.Packages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(packageType: Swift.String, packageName: Swift.String, _ query: GitHubContracts10.User.Packages.Versions.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.PackageVersion]
            func get(packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure) -> GitHub.PackageVersion
            func delete(packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure)
            func restore(packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Packages.Versions: HTTP.Interface {}

extension GitHubContracts10.User.Packages.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/packages"
        \.packageType
        \.packageName
        "versions"
        HTTP.Query.form(GitHubContracts10.User.Packages.Versions.Request.ListQuery.self)
    }
}

extension GitHubContracts10.User.Packages.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
    }
}

extension GitHubContracts10.User.Packages.Versions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
    }
}

extension GitHubContracts10.User.Packages.Versions.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
        "restore"
    }
}

extension GitHubContracts10.User.Packages.Versions {
    public enum Request {}
}

extension GitHubContracts10.User.Packages.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var state: GitHubContracts10.User.Packages.Versions.Request.ListQuery.State?

        public init(page: Int64? = nil, perPage: Int64? = nil, state: GitHubContracts10.User.Packages.Versions.Request.ListQuery.State? = nil) {
            self.page = page
            self.perPage = perPage
            self.state = state
        }
    }
}

extension GitHubContracts10.User.Packages.Versions.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Packages.Versions.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleted
    }
}
