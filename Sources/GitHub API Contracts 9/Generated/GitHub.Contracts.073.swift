public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.MarketplaceListing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stubbed: Stubbed.Interface, Sendable {
        public protocol Interface {
            var accounts: GitHubContracts9.MarketplaceListing.Stubbed.Accounts { get }
            var plans: GitHubContracts9.MarketplaceListing.Stubbed.Plans { get }
        }
    }
}

extension GitHubContracts9.MarketplaceListing.Stubbed: HTTP.Interface {}
