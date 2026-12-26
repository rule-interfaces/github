public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9.Gists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Star: Star.Interface, Sendable {
        public protocol Interface {
            func get(gistId: Swift.String) async throws(GitHub.Failure)
            func replace(gistId: Swift.String) async throws(GitHub.Failure)
            func delete(gistId: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Gists.Star: HTTP.Interface {}

extension GitHubContracts9.Gists.Star.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "gists"
        \.gistId
        "star"
    }
}

extension GitHubContracts9.Gists.Star.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "gists"
        \.gistId
        "star"
    }
}

extension GitHubContracts9.Gists.Star.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "gists"
        \.gistId
        "star"
    }
}
