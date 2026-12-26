public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var verified: Bool
        public var reason: Swift.String
        public var payload: Swift.String?
        public var signature: Swift.String?
        public var verifiedAt: Swift.String?

        public init(verified: Bool, reason: Swift.String, payload: Swift.String? = nil, signature: Swift.String? = nil, verifiedAt: Swift.String? = nil) {
            self.verified = verified
            self.reason = reason
            self.payload = payload
            self.signature = signature
            self.verifiedAt = verifiedAt
        }
    }
}
