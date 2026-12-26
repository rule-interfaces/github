public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeQualityFindingMessage: Hashable, Sendable, JSON.Coded {
        public var text: Swift.String
        public var markdown: Swift.String

        public init(text: Swift.String, markdown: Swift.String) {
            self.text = text
            self.markdown = markdown
        }
    }
}
