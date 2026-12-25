public import Email
public import IETF_RFC_3339
public import IETF_RFC_3986
import Product_Macro

extension GitHub.API.User {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Profile: Equatable, Hashable, Sendable {
        public let id: GitHub.API.User.ID
        public let login: GitHub.API.User.Login
        public let name: String?
        public let email: Email::Email.Address?
        public let avatar: IETF.RFC.`3986`.URI
        public let bio: String?
        public let company: String?
        public let blog: String?
        public let location: String?
        public let repositories: UInt64
        public let gists: UInt64
        public let followers: UInt64
        public let following: UInt64
        public let created: IETF.RFC.`3339`.DateTime
        public let updated: IETF.RFC.`3339`.DateTime
    }
}
