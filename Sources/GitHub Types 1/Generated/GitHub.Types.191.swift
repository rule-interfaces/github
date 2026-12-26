public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAnalysisTool: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var version: Swift.String?
        public var guid: Swift.String?

        public init(name: Swift.String? = nil, version: Swift.String? = nil, guid: Swift.String? = nil) {
            self.name = name
            self.version = version
            self.guid = guid
        }
    }
}
