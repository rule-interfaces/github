public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.Environments.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicKey: PublicKey.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, environmentName: Swift.String) async throws(GitHub.Failure) -> GitHub.ActionsPublicKey
        }
    }
}

extension GitHubContracts5.Repos.Environments.Secrets.PublicKey: HTTP.Interface {}

extension GitHubContracts5.Repos.Environments.Secrets.PublicKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "environments"
        \.environmentName
        "secrets/public-key"
    }
}
