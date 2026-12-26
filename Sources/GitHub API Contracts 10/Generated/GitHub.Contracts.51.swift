public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.Users.Attestations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteRequest: DeleteRequest.Interface, Sendable {
        public protocol Interface {
            func create(username: Swift.String, _ request: GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts10.Users.Attestations.DeleteRequest: HTTP.Interface {}

extension GitHubContracts10.Users.Attestations.DeleteRequest.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "users"
        \.username
        "attestations/delete-request"
        HTTP.Body.json(GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.self)
    }
}

extension GitHubContracts10.Users.Attestations.DeleteRequest {
    public enum Request {}
}

extension GitHubContracts10.Users.Attestations.DeleteRequest.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case subjectDigests(GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.SubjectDigests)
        indirect case attestationIds(GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.AttestationIds)
        case other(JSON)
    }
}

extension GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && GitHub.has(json, ["subject_digests"]) {
                    return .subjectDigests(try GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.SubjectDigests.coder.parse(json: json))
                }
                if json.isObject && GitHub.has(json, ["attestation_ids"]) {
                    return .attestationIds(try GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.AttestationIds.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .subjectDigests(let value): try GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.SubjectDigests.coder.json(value)
                case .attestationIds(let value): try GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody.AttestationIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubjectDigests: Hashable, Sendable, JSON.Coded {
        public var subjectDigests: [Swift.String]

        public init(subjectDigests: [Swift.String]) {
            self.subjectDigests = subjectDigests
        }
    }
}

extension GitHubContracts10.Users.Attestations.DeleteRequest.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationIds: Hashable, Sendable, JSON.Coded {
        public var attestationIds: [Int64]

        public init(attestationIds: [Int64]) {
            self.attestationIds = attestationIds
        }
    }
}
