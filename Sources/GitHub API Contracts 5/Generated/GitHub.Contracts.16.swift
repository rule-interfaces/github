public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts5.Repos.CodeScanning.Codeql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            func list(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> [GitHub.CodeScanningCodeqlDatabase]
            func get(owner: Swift.String, repo: Swift.String, language: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeScanningCodeqlDatabase
            func delete(owner: Swift.String, repo: Swift.String, language: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.Databases: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Codeql.Databases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/databases"
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/databases"
        \.language
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.Databases.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/databases"
        \.language
    }
}
