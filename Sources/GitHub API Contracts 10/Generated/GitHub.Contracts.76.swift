public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users.Settings.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiCredit: AiCredit.Interface, Sendable {
        public protocol Interface {
            var usage: GitHubContracts10.Users.Settings.Billing.AiCredit.Usage { get }
        }
    }
}

extension GitHubContracts10.Users.Settings.Billing.AiCredit: HTTP.Interface {}
