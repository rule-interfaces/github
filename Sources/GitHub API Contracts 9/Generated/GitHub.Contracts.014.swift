public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emojis: Emojis.Interface, Sendable {
        public protocol Interface {
            func get() async throws(GitHub.Failure) -> [Swift.String: Swift.String]
        }
    }
}

extension GitHubContracts9.Emojis: HTTP.Interface {}

extension GitHubContracts9.Emojis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "emojis"
    }
}
