public import IETF_RFC_3339
import Product_Macro
public import Tagged

extension GitHub.API.Issue.Comments {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Entry: Equatable, Hashable, Sendable {
        public let id: ID
        public let body: String
        public let author: GitHub.API.User.Login
        public let association: String
        public let app: String?
        public let created: IETF.RFC.`3339`.DateTime
        public let address: String
    }
}

extension GitHub.API.Issue.Comments.Entry {
    public typealias ID = Tagged<GitHub.API.Issue.Comments.Entry, Int64>
}
