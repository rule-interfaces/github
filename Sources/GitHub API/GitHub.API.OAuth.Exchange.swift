public import IETF_RFC_3986
import Product_Macro

extension GitHub.API.OAuth {
    // UNFROZEN: an OAuth request that may gain parameters.
    @Memberwise
    public struct Exchange: Equatable, Hashable, Sendable {
        public let client: String
        public let secret: String
        public let code: String
        @Default(nil)
        public let redirect: IETF.RFC.`3986`.URI?
        @Default(nil)
        public let verifier: String?
    }
}
