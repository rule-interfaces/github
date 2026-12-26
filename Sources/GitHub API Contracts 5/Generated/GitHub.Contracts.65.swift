import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.DependencyGraph {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sbom: Sbom.Interface, Sendable {
        public protocol Interface {
            var fetchReport: GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport { get }
            var generateReport: GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport { get }
            func get(
                owner: Swift.String,
                repo: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders, GitHub.DependencyGraphSpdxSbom>
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom: HTTP.Interface {}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependency-graph/sbom"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders>, HTTP.Reply.JSON<GitHub.DependencyGraphSpdxSbom.Codec>>,
            GitHub.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders.self), HTTP.Reply.JSON(GitHub.DependencyGraphSpdxSbom.coder)), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom {
    public enum Reply {}
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
