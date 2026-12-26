public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningVariantAnalysisRepository: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var fullName: Swift.String
        public var `private`: Bool
        public var stargazersCount: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: Int64, name: Swift.String, fullName: Swift.String, private: Bool, stargazersCount: Int64, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.name = name
            self.fullName = fullName
            self.`private` = `private`
            self.stargazersCount = stargazersCount
            self.updatedAt = updatedAt
        }
    }
}
