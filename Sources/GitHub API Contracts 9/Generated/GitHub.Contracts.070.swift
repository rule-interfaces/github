public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9.MarketplaceListing.Stubbed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func get(accountId: Int64) async throws(GitHub.Failure) -> GitHub.MarketplacePurchase
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed.Accounts: HTTP.Interface {}

extension GitHubContracts9.MarketplaceListing.Stubbed.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace_listing/stubbed/accounts"
        \.accountId
    }
}
