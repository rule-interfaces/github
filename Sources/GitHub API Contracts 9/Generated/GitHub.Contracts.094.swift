public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var billing: GitHubContracts9.Organizations.Settings.Billing { get }
        }
    }
}

extension GitHubContracts9.Organizations.Settings: HTTP.Interface {}
