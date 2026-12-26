public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretScanning: SecretScanning.Interface, Sendable {
        public protocol Interface {
            var alerts: GitHubContracts7.Repos.SecretScanning.Alerts { get }
            var customPatterns: GitHubContracts7.Repos.SecretScanning.CustomPatterns { get }
            var pushProtectionBypasses: GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses { get }
            var scanHistory: GitHubContracts7.Repos.SecretScanning.ScanHistory { get }
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning: HTTP.Interface {}
