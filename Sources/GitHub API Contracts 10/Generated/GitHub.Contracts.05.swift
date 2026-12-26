public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts10.User.Codespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            func create(codespaceName: Swift.String) async throws(GitHub.Failure) -> GitHub.CodespaceExportDetails
            func get(codespaceName: Swift.String, exportId: Swift.String) async throws(GitHub.Failure) -> GitHub.CodespaceExportDetails
        }
    }
}

extension GitHubContracts10.User.Codespaces.Exports: HTTP.Interface {}

extension GitHubContracts10.User.Codespaces.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user/codespaces"
        \.codespaceName
        "exports"
    }
}

extension GitHubContracts10.User.Codespaces.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user/codespaces/secrets/{}/repositories")
        "user/codespaces"
        \.codespaceName
        "exports"
        \.exportId
    }
}
