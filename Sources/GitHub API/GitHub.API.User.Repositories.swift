public import IETF_RFC_3339
public import Order
import Product_Macro

extension GitHub.API.User {
    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    @Memberwise
    public struct Repositories: Equatable, Hashable, Sendable {
        @Default(nil)
        public let visibility: GitHub.API.Repository.Visibility?
        @Default(nil)
        public let affiliation: String?
        @Default(nil)
        public let type: GitHub.API.User.Selection?
        @Default(nil)
        public let sort: GitHub.API.Repository.Sort?
        @Default(nil)
        public let direction: Order.Direction?
        @Default(nil)
        public let page: GitHub.API.Page.Number?
        @Default(nil)
        public let size: GitHub.API.Page.Size?
        @Default(nil)
        public let since: IETF.RFC.`3339`.DateTime?
        @Default(nil)
        public let before: IETF.RFC.`3339`.DateTime?
    }
}
