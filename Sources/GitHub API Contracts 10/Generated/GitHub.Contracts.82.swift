public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var billing: GitHubContracts10.Users.Settings.Billing { get }
        }
    }
}

extension GitHubContracts10.Users.Settings: HTTP.Interface {}
