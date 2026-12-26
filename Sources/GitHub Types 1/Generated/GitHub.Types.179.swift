public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvent: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var refType: Swift.String
        public var fullRef: Swift.String
        public var masterBranch: Swift.String
        public var pusherType: Swift.String
        public var description: Swift.String?

        public init(ref: Swift.String, refType: Swift.String, fullRef: Swift.String, masterBranch: Swift.String, pusherType: Swift.String, description: Swift.String? = nil) {
            self.ref = ref
            self.refType = refType
            self.fullRef = fullRef
            self.masterBranch = masterBranch
            self.pusherType = pusherType
            self.description = description
        }
    }
}
