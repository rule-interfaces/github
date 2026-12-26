public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts7.Repos.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScanHistory: ScanHistory.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.SecretScanningScanHistory
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.ScanHistory: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.ScanHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/scan-history"
    }
}
