public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feeds: Feeds.Interface, Sendable {
        public protocol Interface {
            func get() async throws(GitHub.Failure) -> GitHub.Feed
        }
    }
}

extension GitHubContracts9.Feeds: HTTP.Interface {}

extension GitHubContracts9.Feeds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feeds"
    }
}
