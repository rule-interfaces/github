public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var aiCredit: GitHubContracts9.Organizations.Settings.Billing.AiCredit { get }
            var budgets: GitHubContracts9.Organizations.Settings.Billing.Budgets { get }
            var premiumRequest: GitHubContracts9.Organizations.Settings.Billing.PremiumRequest { get }
            var usage: GitHubContracts9.Organizations.Settings.Billing.Usage { get }
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing: HTTP.Interface {}
