import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestations: Attestations.Interface, Sendable {
        public protocol Interface {
            var bulkList: GitHubContracts1.Orgs.Attestations.BulkList { get }
            var deleteRequest: GitHubContracts1.Orgs.Attestations.DeleteRequest { get }
            var digest: GitHubContracts1.Orgs.Attestations.Digest { get }
            var repositories: GitHubContracts1.Orgs.Attestations.Repositories { get }
            func delete(org: Swift.String, attestationId: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func get(
                org: Swift.String,
                subjectDigest: Swift.String,
                _ query: GitHubContracts1.Orgs.Attestations.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Attestations.Reply.Get
        }
    }
}

extension GitHubContracts1.Orgs.Attestations: HTTP.Interface {}

extension GitHubContracts1.Orgs.Attestations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "attestations"
        \.attestationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts1.Orgs.Attestations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/attestations/repositories")
        "orgs"
        \.org
        "attestations"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts1.Orgs.Attestations.Request.GetQuery.self)
    }
}

extension GitHubContracts1.Orgs.Attestations {
    public enum Request {}
}

extension GitHubContracts1.Orgs.Attestations.Request {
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

extension GitHubContracts1.Orgs.Attestations {
    public enum Reply {}
}

extension GitHubContracts1.Orgs.Attestations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var attestations: [GitHubContracts1.Orgs.Attestations.Reply.Get.Attestations]?

        public init(attestations: [GitHubContracts1.Orgs.Attestations.Reply.Get.Attestations]? = nil) {
            self.attestations = attestations
        }
    }
}

extension GitHubContracts1.Orgs.Attestations.Reply.Get.Attestations {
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

extension GitHubContracts1.Orgs.Attestations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var bundle: GitHubContracts1.Orgs.Attestations.Reply.Get.Attestations.Bundle?
        public var repositoryId: Int64?
        public var bundleUrl: Swift.String?
        public var initiator: Swift.String?

        public init(bundle: GitHubContracts1.Orgs.Attestations.Reply.Get.Attestations.Bundle? = nil, repositoryId: Int64? = nil, bundleUrl: Swift.String? = nil, initiator: Swift.String? = nil) {
            self.bundle = bundle
            self.repositoryId = repositoryId
            self.bundleUrl = bundleUrl
            self.initiator = initiator
        }
    }
}
