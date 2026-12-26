public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GitHubContracts5.Repos.DependencyGraph.Sbom {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FetchReport: FetchReport.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, sbomUuid: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport: HTTP.Interface {}

extension GitHubContracts5.Repos.DependencyGraph.Sbom.FetchReport.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "dependency-graph/sbom/fetch-report"
        \.sbomUuid
    }
}
