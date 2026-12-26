public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PushEvent: Hashable, Sendable, JSON.Coded {
        public var repositoryId: Int64
        public var pushId: Int64
        public var ref: Swift.String
        public var head: Swift.String
        public var before: Swift.String

        public init(repositoryId: Int64, pushId: Int64, ref: Swift.String, head: Swift.String, before: Swift.String) {
            self.repositoryId = repositoryId
            self.pushId = pushId
            self.ref = ref
            self.head = head
            self.before = before
        }
    }
}
