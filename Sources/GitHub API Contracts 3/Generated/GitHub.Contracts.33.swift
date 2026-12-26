public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretScanning: SecretScanning.Interface, Sendable {
        public protocol Interface {
            var alerts: GitHubContracts3.Orgs.SecretScanning.Alerts { get }
            var customPatterns: GitHubContracts3.Orgs.SecretScanning.CustomPatterns { get }
            var patternConfigurations: GitHubContracts3.Orgs.SecretScanning.PatternConfigurations { get }
        }
    }
}

extension GitHubContracts3.Orgs.SecretScanning: HTTP.Interface {}
