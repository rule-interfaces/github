public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckAnnotation: Hashable, Sendable, JSON.Coded {
        public var path: Swift.String
        public var startLine: Int64
        public var endLine: Int64
        public var blobHref: Swift.String
        public var startColumn: Int64?
        public var endColumn: Int64?
        public var annotationLevel: Swift.String?
        public var title: Swift.String?
        public var message: Swift.String?
        public var rawDetails: Swift.String?

        public init(
            path: Swift.String,
            startLine: Int64,
            endLine: Int64,
            blobHref: Swift.String,
            startColumn: Int64? = nil,
            endColumn: Int64? = nil,
            annotationLevel: Swift.String? = nil,
            title: Swift.String? = nil,
            message: Swift.String? = nil,
            rawDetails: Swift.String? = nil
        ) {
            self.path = path
            self.startLine = startLine
            self.endLine = endLine
            self.blobHref = blobHref
            self.startColumn = startColumn
            self.endColumn = endColumn
            self.annotationLevel = annotationLevel
            self.title = title
            self.message = message
            self.rawDetails = rawDetails
        }
    }
}
