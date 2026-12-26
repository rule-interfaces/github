public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enterprises: Enterprises.Interface, Sendable {
        public protocol Interface {
            var actions: GitHubContracts9.Enterprises.Actions { get }
            var codeSecurity: GitHubContracts9.Enterprises.CodeSecurity { get }
            var copilot: GitHubContracts9.Enterprises.Copilot { get }
            var dependabot: GitHubContracts9.Enterprises.Dependabot { get }
        }
    }
}

extension GitHubContracts9.Enterprises: HTTP.Interface {}
