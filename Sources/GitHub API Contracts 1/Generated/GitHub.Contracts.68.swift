public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodeScanning: CodeScanning.Interface, Sendable {
        public protocol Interface {
            var aiScan: GitHubContracts1.Orgs.CodeScanning.AiScan { get }
            var alerts: GitHubContracts1.Orgs.CodeScanning.Alerts { get }
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning: HTTP.Interface {}
