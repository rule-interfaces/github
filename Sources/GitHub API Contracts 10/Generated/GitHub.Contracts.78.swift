public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users.Settings.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PremiumRequest: PremiumRequest.Interface, Sendable {
        public protocol Interface {
            var usage: GitHubContracts10.Users.Settings.Billing.PremiumRequest.Usage { get }
        }
    }
}

extension GitHubContracts10.Users.Settings.Billing.PremiumRequest: HTTP.Interface {}
