public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Codeql: Codeql.Interface, Sendable {
        public protocol Interface {
            var databases: GitHubContracts5.Repos.CodeScanning.Codeql.Databases { get }
            var variantAnalyses: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses { get }
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql: HTTP.Interface {}
