public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts9.Gitignore {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(GitHub.Failure) -> [Swift.String]
            func get(name: Swift.String) async throws(GitHub.Failure) -> GitHub.GitignoreTemplate
        }
    }
}

extension GitHubContracts9.Gitignore.Templates: HTTP.Interface {}

extension GitHubContracts9.Gitignore.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gitignore/templates"
    }
}

extension GitHubContracts9.Gitignore.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gitignore/templates"
        \.name
    }
}
