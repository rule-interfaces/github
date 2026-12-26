import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestations: Attestations.Interface, Sendable {
        public protocol Interface {
            var bulkList: GitHubContracts10.Users.Attestations.BulkList { get }
            var deleteRequest: GitHubContracts10.Users.Attestations.DeleteRequest { get }
            var digest: GitHubContracts10.Users.Attestations.Digest { get }
            func delete(username: Swift.String, attestationId: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func get(
                username: Swift.String,
                subjectDigest: Swift.String,
                _ query: GitHubContracts10.Users.Attestations.Request.GetQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHubContracts10.Users.Attestations.Reply.GetReply>
        }
    }
}

extension GitHubContracts10.Users.Attestations: HTTP.Interface {}

extension GitHubContracts10.Users.Attestations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "users"
        \.username
        "attestations"
        \.attestationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.Attestations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "users"
        \.username
        "attestations"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts10.Users.Attestations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<GitHubContracts10.Users.Attestations.Reply.GetReply>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), GitHubContracts10.Users.Attestations.Reply.GetReply.coder), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts10.Users.Attestations {
    public enum Request {}
}

extension GitHubContracts10.Users.Attestations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?
        public var predicateType: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil, predicateType: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
            self.predicateType = predicateType
        }
    }
}

extension GitHubContracts10.Users.Attestations {
    public enum Reply {}
}

extension GitHubContracts10.Users.Attestations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var attestations: [GitHubContracts10.Users.Attestations.Reply.Get.Attestations]?

        public init(attestations: [GitHubContracts10.Users.Attestations.Reply.Get.Attestations]? = nil) {
            self.attestations = attestations
        }
    }
}

extension GitHubContracts10.Users.Attestations.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(GitHubContracts10.Users.Attestations.Reply.Get)
        case created
        case noContent
    }
}

extension GitHubContracts10.Users.Attestations.Reply.Get.Attestations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bundle: Hashable, Sendable, JSON.Coded {
        @Named("mediaType")
        public var mediaType: Swift.String?
        @Named("verificationMaterial")
        public var verificationMaterial: JSON?
        @Named("dsseEnvelope")
        public var dsseEnvelope: JSON?

        public init(mediaType: Swift.String? = nil, verificationMaterial: JSON? = nil, dsseEnvelope: JSON? = nil) {
            self.mediaType = mediaType
            self.verificationMaterial = verificationMaterial
            self.dsseEnvelope = dsseEnvelope
        }
    }
}

extension GitHubContracts10.Users.Attestations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var bundle: GitHubContracts10.Users.Attestations.Reply.Get.Attestations.Bundle?
        public var repositoryId: Int64?
        public var bundleUrl: Swift.String?
        public var initiator: Swift.String?

        public init(bundle: GitHubContracts10.Users.Attestations.Reply.Get.Attestations.Bundle? = nil, repositoryId: Int64? = nil, bundleUrl: Swift.String? = nil, initiator: Swift.String? = nil) {
            self.bundle = bundle
            self.repositoryId = repositoryId
            self.bundleUrl = bundleUrl
            self.initiator = initiator
        }
    }
}

extension GitHubContracts10.Users.Attestations.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<GitHubContracts10.Users.Attestations.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(GitHubContracts10.Users.Attestations.Reply.Get.coder).parse(&reply))
                case 201: .created
                case 204: .noContent
                default: throw .malformed
                }
            },
            writing: { (value: GitHubContracts10.Users.Attestations.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(GitHubContracts10.Users.Attestations.Reply.Get.coder).serialize(value, into: &reply)
                case (.created, 201): break
                case (.noContent, 204): break
                default: throw .unprintable
                }
            }
        )
    }
}
