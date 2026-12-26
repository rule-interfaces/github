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

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Packages: Packages.Interface, Sendable {
        public protocol Interface {
            var versions: GitHubContracts3.Orgs.Packages.Versions { get }
            func list(org: Swift.String, _ query: GitHubContracts3.Orgs.Packages.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.Package]
            func get(org: Swift.String, packageType: Swift.String, packageName: Swift.String) async throws(GitHub.Failure) -> GitHub.Package
            func delete(org: Swift.String, packageType: Swift.String, packageName: Swift.String) async throws(GitHub.Failure)
            func restore(org: Swift.String, packageType: Swift.String, packageName: Swift.String, _ query: GitHubContracts3.Orgs.Packages.Request.RestoreQuery) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.Packages: HTTP.Interface {}

extension GitHubContracts3.Orgs.Packages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "packages"
        HTTP.Query.form(GitHubContracts3.Orgs.Packages.Request.ListQuery.self)
    }
}

extension GitHubContracts3.Orgs.Packages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "packages"
        \.packageType
        \.packageName
    }
}

extension GitHubContracts3.Orgs.Packages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "packages"
        \.packageType
        \.packageName
    }
}

extension GitHubContracts3.Orgs.Packages.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "packages"
        \.packageType
        \.packageName
        "restore"
        HTTP.Query.form(GitHubContracts3.Orgs.Packages.Request.RestoreQuery.self)
    }
}

extension GitHubContracts3.Orgs.Packages {
    public enum Request {}
}

extension GitHubContracts3.Orgs.Packages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var packageType: GitHubContracts3.Orgs.Packages.Request.ListQuery.PackageType
        public var visibility: GitHubContracts3.Orgs.Packages.Request.ListQuery.Visibility?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            packageType: GitHubContracts3.Orgs.Packages.Request.ListQuery.PackageType,
            visibility: GitHubContracts3.Orgs.Packages.Request.ListQuery.Visibility? = nil,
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

extension GitHubContracts3.Orgs.Packages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var token: Swift.String?

        public init(token: Swift.String? = nil) {
            self.token = token
        }
    }
}

extension GitHubContracts3.Orgs.Packages.Request.ListQuery.PackageType {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Packages.Request.ListQuery.Visibility {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts3.Orgs.Packages.Request.ListQuery {
    public enum PackageType: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case npm
        case maven
        case rubygems
        case docker
        case nuget
        case container
    }
}

extension GitHubContracts3.Orgs.Packages.Request.ListQuery {
    public enum Visibility: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
        case `internal`
    }
}
