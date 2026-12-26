public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckImmutableReleases: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var enforcedByOwner: Bool

        public init(enabled: Bool, enforcedByOwner: Bool) {
            self.enabled = enabled
            self.enforcedByOwner = enforcedByOwner
        }
    }
}
