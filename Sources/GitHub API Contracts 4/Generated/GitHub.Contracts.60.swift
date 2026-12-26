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
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts4.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestations: Attestations.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts4.Repos.Attestations.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Attestations.Reply.Create
            func get(
                owner: Swift.String,
                repo: Swift.String,
                subjectDigest: Swift.String,
                _ query: GitHubContracts4.Repos.Attestations.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHubContracts4.Repos.Attestations.Reply.Get
        }
    }
}

extension GitHubContracts4.Repos.Attestations: HTTP.Interface {}

extension GitHubContracts4.Repos.Attestations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "attestations"
        HTTP.Body.json(GitHubContracts4.Repos.Attestations.Request.Create.self)
    }
}

extension GitHubContracts4.Repos.Attestations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "attestations"
        HTTP.Segments.Reserved<Swift.String>()
        HTTP.Query.form(GitHubContracts4.Repos.Attestations.Request.GetQuery.self)
    }
}

extension GitHubContracts4.Repos.Attestations {
    public enum Request {}
}

extension GitHubContracts4.Repos.Attestations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bundle: GitHubContracts4.Repos.Attestations.Request.Create.Bundle

        public init(bundle: GitHubContracts4.Repos.Attestations.Request.Create.Bundle) {
            self.bundle = bundle
        }
    }
}

extension GitHubContracts4.Repos.Attestations.Request {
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

extension GitHubContracts4.Repos.Attestations {
    public enum Reply {}
}

extension GitHubContracts4.Repos.Attestations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension GitHubContracts4.Repos.Attestations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var attestations: [GitHubContracts4.Repos.Attestations.Reply.Get.Attestations]?

        public init(attestations: [GitHubContracts4.Repos.Attestations.Reply.Get.Attestations]? = nil) {
            self.attestations = attestations
        }
    }
}

extension GitHubContracts4.Repos.Attestations.Request.Create {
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

extension GitHubContracts4.Repos.Attestations.Reply.Get.Attestations {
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

extension GitHubContracts4.Repos.Attestations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attestations: Hashable, Sendable, JSON.Coded {
        public var bundle: GitHubContracts4.Repos.Attestations.Reply.Get.Attestations.Bundle?
        public var repositoryId: Int64?
        public var bundleUrl: Swift.String?
        public var initiator: Swift.String?

        public init(bundle: GitHubContracts4.Repos.Attestations.Reply.Get.Attestations.Bundle? = nil, repositoryId: Int64? = nil, bundleUrl: Swift.String? = nil, initiator: Swift.String? = nil) {
            self.bundle = bundle
            self.repositoryId = repositoryId
            self.bundleUrl = bundleUrl
            self.initiator = initiator
        }
    }
}
