public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcCustomSubRepo: Hashable, Sendable, JSON.Coded {
        public var useDefault: Bool
        public var includeClaimKeys: [Swift.String]?
        public var useImmutableSubject: Bool?
        public var subClaimPrefix: Swift.String?

        public init(useDefault: Bool, includeClaimKeys: [Swift.String]? = nil, useImmutableSubject: Bool? = nil, subClaimPrefix: Swift.String? = nil) {
            self.useDefault = useDefault
            self.includeClaimKeys = includeClaimKeys
            self.useImmutableSubject = useImmutableSubject
            self.subClaimPrefix = subClaimPrefix
        }
    }
}
