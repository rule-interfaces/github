public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts9.Installation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func delete() async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts9.Installation.Token: HTTP.Interface {}

extension GitHubContracts9.Installation.Token.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "installation/token"
    }
}
