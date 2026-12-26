public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repos: Repos.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: Swift.String,
                repo: Swift.String,
                codeqlVariantAnalysisId: Int64,
                repoOwner: Swift.String,
                repoName: Swift.String
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysisRepoTask
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/variant-analyses"
        \.codeqlVariantAnalysisId
        "repos"
        \.repoOwner
        \.repoName
    }
}
