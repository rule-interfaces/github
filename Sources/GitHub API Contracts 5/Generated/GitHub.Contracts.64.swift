public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.DependencyGraph.Sbom {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateReport: GenerateReport.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Reply.Get
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport: HTTP.Interface {}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependency-graph/sbom/generate-report"
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport {
    public enum Reply {}
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.GenerateReport.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var sbomUrl: Swift.String?

        public init(sbomUrl: Swift.String? = nil) {
            self.sbomUrl = sbomUrl
        }
    }
}
