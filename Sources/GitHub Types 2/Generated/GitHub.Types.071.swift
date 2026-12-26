public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAnalysis: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String
        public var commitSha: Swift.String
        public var analysisKey: Swift.String
        public var environment: Swift.String
        public var error: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resultsCount: Int64
        public var rulesCount: Int64
        public var id: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sarifId: Swift.String
        public var tool: GitHub.CodeScanningAnalysisTool
        public var deletable: Bool
        public var warning: Swift.String
        public var category: Swift.String?

        public init(
            ref: Swift.String,
            commitSha: Swift.String,
            analysisKey: Swift.String,
            environment: Swift.String,
            error: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resultsCount: Int64,
            rulesCount: Int64,
            id: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sarifId: Swift.String,
            tool: GitHub.CodeScanningAnalysisTool,
            deletable: Bool,
            warning: Swift.String,
            category: Swift.String? = nil
        ) {
            self.ref = ref
            self.commitSha = commitSha
            self.analysisKey = analysisKey
            self.environment = environment
            self.error = error
            self.createdAt = createdAt
            self.resultsCount = resultsCount
            self.rulesCount = rulesCount
            self.id = id
            self.url = url
            self.sarifId = sarifId
            self.tool = tool
            self.deletable = deletable
            self.warning = warning
            self.category = category
        }
    }
}
