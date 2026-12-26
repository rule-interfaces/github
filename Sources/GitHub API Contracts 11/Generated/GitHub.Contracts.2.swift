public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GitHubContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zen: Zen.Interface, Sendable {
        public protocol Interface {
            func get() async throws(GitHub.Failure) -> Swift.String
        }
    }
}

extension GitHubContracts11.Zen: HTTP.Interface {}

extension GitHubContracts11.Zen.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "zen"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: GitHub.Failure.refusal)
    }
}
