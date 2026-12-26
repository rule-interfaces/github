public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MarketplaceListing: MarketplaceListing.Interface, Sendable {
        public protocol Interface {
            var accounts: GitHubContracts9.MarketplaceListing.Accounts { get }
            var plans: GitHubContracts9.MarketplaceListing.Plans { get }
            var stubbed: GitHubContracts9.MarketplaceListing.Stubbed { get }
        }
    }
}

extension GitHubContracts9.MarketplaceListing: HTTP.Interface {}
