public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteEvent: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var refType: Swift.String
        public var fullRef: Swift.String
        public var pusherType: Swift.String

        public init(ref: Swift.String, refType: Swift.String, fullRef: Swift.String, pusherType: Swift.String) {
            self.ref = ref
            self.refType = refType
            self.fullRef = fullRef
            self.pusherType = pusherType
        }
    }
}
