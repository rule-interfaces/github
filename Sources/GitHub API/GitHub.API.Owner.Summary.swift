public import IETF_RFC_3986
import Product_Macro

extension GitHub.API.Owner {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Summary: Equatable, Hashable, Sendable {
        public let id: ID
        public let login: Login
        public let node: String
        public let avatar: IETF.RFC.`3986`.URI
        public let gravatar: String
        public let url: IETF.RFC.`3986`.URI
        public let html: IETF.RFC.`3986`.URI
        public let type: String
        public let isSiteAdmin: Bool
    }
}
