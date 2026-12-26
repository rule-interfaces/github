public import Coder
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sarifs: Sarifs.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts5.Repos.CodeScanning.Sarifs.Request.Create) async throws(GitHub.Failure) -> GitHub.CodeScanningSarifsReceipt
            func get(owner: Swift.String, repo: Swift.String, sarifId: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeScanningSarifsStatus
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Sarifs: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Sarifs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "code-scanning/sarifs"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.Sarifs.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Sarifs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/sarifs"
        \.sarifId
    }
}

extension GitHubContracts5.Repos.CodeScanning.Sarifs {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Sarifs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commitSha: Swift.String
        public var ref: Swift.String
        public var sarif: Swift.String
        public var checkoutUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var toolName: Swift.String?
        public var validate: Bool?

        public init(
            commitSha: Swift.String,
            ref: Swift.String,
            sarif: Swift.String,
            checkoutUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toolName: Swift.String? = nil,
            validate: Bool? = nil
        ) {
            self.commitSha = commitSha
            self.ref = ref
            self.sarif = sarif
            self.checkoutUri = checkoutUri
            self.startedAt = startedAt
            self.toolName = toolName
            self.validate = validate
        }
    }
}
