public import IETF_RFC_3339
import Product_Macro
public import Tagged

extension GitHub.API.Issue {

    // UNFROZEN: a GitHub API request; more of its parameters may be sent.
    @Memberwise
    public struct Comments: Equatable, Hashable, Sendable {
        public let repository: GitHub.API.Repository.Slug
        public let number: GitHub.API.Issue.Number
        @Default(nil)
        public let since: IETF.RFC.`3339`.DateTime?
        @Default(GitHub.API.Page.Number.first)
        public let page: GitHub.API.Page.Number
        @Default(GitHub.API.Page.Size.maximum)
        public let size: GitHub.API.Page.Size
    }
}
