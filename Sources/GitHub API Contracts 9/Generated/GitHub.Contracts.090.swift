public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations.Settings.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PremiumRequest: PremiumRequest.Interface, Sendable {
        public protocol Interface {
            var usage: GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage { get }
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest: HTTP.Interface {}
