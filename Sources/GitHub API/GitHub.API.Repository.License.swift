public import IETF_RFC_3986
import Product_Macro

extension GitHub.API.Repository {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct License: Equatable, Hashable, Sendable {
        public let key: String
        public let name: String
        public let spdx: String
        public let url: IETF.RFC.`3986`.URI?
        public let node: String
    }
}
