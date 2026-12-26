public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var aiCredit: GitHubContracts10.Users.Settings.Billing.AiCredit { get }
            var premiumRequest: GitHubContracts10.Users.Settings.Billing.PremiumRequest { get }
            var usage: GitHubContracts10.Users.Settings.Billing.Usage { get }
        }
    }
}

extension GitHubContracts10.Users.Settings.Billing: HTTP.Interface {}
