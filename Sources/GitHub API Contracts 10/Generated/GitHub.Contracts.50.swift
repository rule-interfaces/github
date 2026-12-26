import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.Users.Attestations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkList: BulkList.Interface, Sendable {
        public protocol Interface {
            func create(
                username: Swift.String,
                _ query: GitHubContracts10.Users.Attestations.BulkList.Request.CreateQuery,
                _ request: GitHubContracts10.Users.Attestations.BulkList.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts10.Users.Attestations.BulkList.Reply.Create
        }
    }
}

extension GitHubContracts10.Users.Attestations.BulkList: HTTP.Interface {}

extension GitHubContracts10.Users.Attestations.BulkList.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "attestations/bulk-list"
        HTTP.Query.form(GitHubContracts10.Users.Attestations.BulkList.Request.CreateQuery.self)
        HTTP.Body.json(GitHubContracts10.Users.Attestations.BulkList.Request.Create.self)
    }
}

extension GitHubContracts10.Users.Attestations.BulkList {
    public enum Request {}
}

extension GitHubContracts10.Users.Attestations.BulkList.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var before: Swift.String?
        public var after: Swift.String?

        public init(perPage: Int64? = nil, before: Swift.String? = nil, after: Swift.String? = nil) {
            self.perPage = perPage
            self.before = before
            self.after = after
        }
    }
}

extension GitHubContracts10.Users.Attestations.BulkList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subjectDigests: [Swift.String]
        public var predicateType: Swift.String?

        public init(subjectDigests: [Swift.String], predicateType: Swift.String? = nil) {
            self.subjectDigests = subjectDigests
            self.predicateType = predicateType
        }
    }
}

extension GitHubContracts10.Users.Attestations.BulkList {
    public enum Reply {}
}

extension GitHubContracts10.Users.Attestations.BulkList.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var attestationsSubjectDigests: [Swift.String: [GitHubContracts10.Users.Attestations.BulkList.Reply.Create.AttestationsSubjectDigests]]?
        public var pageInfo: GitHubContracts10.Users.Attestations.BulkList.Reply.Create.PageInfo?

        public init(
            attestationsSubjectDigests: [Swift.String: [GitHubContracts10.Users.Attestations.BulkList.Reply.Create.AttestationsSubjectDigests]]? = nil,
            pageInfo: GitHubContracts10.Users.Attestations.BulkList.Reply.Create.PageInfo? = nil
        ) {
            self.attestationsSubjectDigests = attestationsSubjectDigests
            self.pageInfo = pageInfo
        }
    }
}

extension GitHubContracts10.Users.Attestations.BulkList.Reply.Create.AttestationsSubjectDigests {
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

extension GitHubContracts10.Users.Attestations.BulkList.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationsSubjectDigests: Hashable, Sendable, JSON.Coded {
        public var bundle: GitHubContracts10.Users.Attestations.BulkList.Reply.Create.AttestationsSubjectDigests.Bundle?
        public var repositoryId: Int64?
        public var bundleUrl: Swift.String?

        public init(bundle: GitHubContracts10.Users.Attestations.BulkList.Reply.Create.AttestationsSubjectDigests.Bundle? = nil, repositoryId: Int64? = nil, bundleUrl: Swift.String? = nil) {
            self.bundle = bundle
            self.repositoryId = repositoryId
            self.bundleUrl = bundleUrl
        }
    }
}

extension GitHubContracts10.Users.Attestations.BulkList.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        public var hasNext: Bool?
        public var hasPrevious: Bool?
        public var next: Swift.String?
        public var previous: Swift.String?

        public init(hasNext: Bool? = nil, hasPrevious: Bool? = nil, next: Swift.String? = nil, previous: Swift.String? = nil) {
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
            self.next = next
            self.previous = previous
        }
    }
}
