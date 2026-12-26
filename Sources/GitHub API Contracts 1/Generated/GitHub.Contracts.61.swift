public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GitHubContracts1.Orgs.Attestations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Digest: Digest.Interface, Sendable {
        public protocol Interface {
            func delete(org: Swift.String, subjectDigest: Swift.String) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension GitHubContracts1.Orgs.Attestations.Digest: HTTP.Interface {}

extension GitHubContracts1.Orgs.Attestations.Digest.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "attestations/digest"
        HTTP.Segments.Reserved<Swift.String>()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}
