public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts8.App.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suspended: Suspended.Interface, Sendable {
        public protocol Interface {
            func replace(installationId: Int64) async throws(GitHub.Failure)
            func delete(installationId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts8.App.Installations.Suspended: HTTP.Interface {}

extension GitHubContracts8.App.Installations.Suspended.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "app/installations"
        \.installationId
        "suspended"
    }
}

extension GitHubContracts8.App.Installations.Suspended.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "app/installations"
        \.installationId
        "suspended"
    }
}
