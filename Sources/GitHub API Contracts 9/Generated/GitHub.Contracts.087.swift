public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations.Settings.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiCredit: AiCredit.Interface, Sendable {
        public protocol Interface {
            var usage: GitHubContracts9.Organizations.Settings.Billing.AiCredit.Usage { get }
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.AiCredit: HTTP.Interface {}
