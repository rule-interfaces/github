public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts5.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeScanning: CodeScanning.Interface, Sendable {
        public protocol Interface {
            var agenticAutofixes: GitHubContracts5.Repos.CodeScanning.AgenticAutofixes { get }
            var aiScan: GitHubContracts5.Repos.CodeScanning.AiScan { get }
            var alerts: GitHubContracts5.Repos.CodeScanning.Alerts { get }
            var analyses: GitHubContracts5.Repos.CodeScanning.Analyses { get }
            var codeql: GitHubContracts5.Repos.CodeScanning.Codeql { get }
            var defaultSetup: GitHubContracts5.Repos.CodeScanning.DefaultSetup { get }
            var sarifs: GitHubContracts5.Repos.CodeScanning.Sarifs { get }
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning: HTTP.Interface {}
