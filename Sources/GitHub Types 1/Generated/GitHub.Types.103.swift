public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeownersErrors: Hashable, Sendable, JSON.Coded {
        public var errors: [GitHub.CodeownersErrors.Errors]

        public init(errors: [GitHub.CodeownersErrors.Errors]) {
            self.errors = errors
        }
    }
}

extension GitHub.CodeownersErrors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var line: Int64
        public var column: Int64
        public var kind: Swift.String
        public var message: Swift.String
        public var path: Swift.String
        public var source: Swift.String?
        public var suggestion: Swift.String?

        public init(line: Int64, column: Int64, kind: Swift.String, message: Swift.String, path: Swift.String, source: Swift.String? = nil, suggestion: Swift.String? = nil) {
            self.line = line
            self.column = column
            self.kind = kind
            self.message = message
            self.path = path
            self.source = source
            self.suggestion = suggestion
        }
    }
}
