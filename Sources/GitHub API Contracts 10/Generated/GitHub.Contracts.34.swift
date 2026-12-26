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

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Packages: Packages.Interface, Sendable {
        public protocol Interface {
            var versions: GitHubContracts10.User.Packages.Versions { get }
            func list(_ query: GitHubContracts10.User.Packages.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.Package]
            func get(packageType: Swift.String, packageName: Swift.String) async throws(GitHub.Failure) -> GitHub.Package
            func delete(packageType: Swift.String, packageName: Swift.String) async throws(GitHub.Failure)
            func restore(packageType: Swift.String, packageName: Swift.String, _ query: GitHubContracts10.User.Packages.Request.RestoreQuery) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.User.Packages: HTTP.Interface {}

extension GitHubContracts10.User.Packages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/packages"
        HTTP.Query.form(GitHubContracts10.User.Packages.Request.ListQuery.self)
    }
}

extension GitHubContracts10.User.Packages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user/packages"
        \.packageType
        \.packageName
    }
}

extension GitHubContracts10.User.Packages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user/packages"
        \.packageType
        \.packageName
    }
}

extension GitHubContracts10.User.Packages.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/packages"
        \.packageType
        \.packageName
        "restore"
        HTTP.Query.form(GitHubContracts10.User.Packages.Request.RestoreQuery.self)
    }
}

extension GitHubContracts10.User.Packages {
    public enum Request {}
}

extension GitHubContracts10.User.Packages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var packageType: GitHubContracts10.User.Packages.Request.ListQuery.PackageType
        public var visibility: GitHubContracts10.User.Packages.Request.ListQuery.Visibility?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            packageType: GitHubContracts10.User.Packages.Request.ListQuery.PackageType,
            visibility: GitHubContracts10.User.Packages.Request.ListQuery.Visibility? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.packageType = packageType
            self.visibility = visibility
            self.page = page
            self.perPage = perPage
        }
    }
}

extension GitHubContracts10.User.Packages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var token: Swift.String?

        public init(token: Swift.String? = nil) {
            self.token = token
        }
    }
}

extension GitHubContracts10.User.Packages.Request.ListQuery.PackageType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Packages.Request.ListQuery.Visibility {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts10.User.Packages.Request.ListQuery {
    public enum PackageType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case npm
        case maven
        case rubygems
        case docker
        case nuget
        case container
    }
}

extension GitHubContracts10.User.Packages.Request.ListQuery {
    public enum Visibility: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
        case `internal`
    }
}
