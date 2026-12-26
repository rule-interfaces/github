public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlertLocation: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String?
        public var startLine: Int64?
        public var endLine: Int64?
        public var startColumn: Int64?
        public var endColumn: Int64?

        public init(path: Swift.String? = nil, startLine: Int64? = nil, endLine: Int64? = nil, startColumn: Int64? = nil, endColumn: Int64? = nil) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.startColumn = startColumn
            self.endColumn = endColumn
        }
    }
}
