public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PorterLargeFile: Hashable, Sendable, JSON.Coded {
        public var refName: Swift.String
        public var path: Swift.String
        public var oid: Swift.String
        public var size: Int64

        public init(refName: Swift.String, path: Swift.String, oid: Swift.String, size: Int64) {
            self.refName = refName
            self.path = path
            self.oid = oid
            self.size = size
        }
    }
}
