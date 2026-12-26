public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts10.Users.Packages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(username: Swift.String, packageType: Swift.String, packageName: Swift.String) async throws(GitHub.Failure) -> [GitHub.PackageVersion]
            func get(username: Swift.String, packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure) -> GitHub.PackageVersion
            func delete(username: Swift.String, packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure)
            func restore(username: Swift.String, packageType: Swift.String, packageName: Swift.String, packageVersionId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.Users.Packages.Versions: HTTP.Interface {}

extension GitHubContracts10.Users.Packages.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "packages"
        \.packageType
        \.packageName
        "versions"
    }
}

extension GitHubContracts10.Users.Packages.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
    }
}

extension GitHubContracts10.Users.Packages.Versions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "users"
        \.username
        "packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
    }
}

extension GitHubContracts10.Users.Packages.Versions.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "packages"
        \.packageType
        \.packageName
        "versions"
        \.packageVersionId
        "restore"
    }
}
