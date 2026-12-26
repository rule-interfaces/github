public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAnalysisDeletion: Hashable, Sendable, JSON.Coded {
        public var nextAnalysisUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var confirmDeleteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(nextAnalysisUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, confirmDeleteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.nextAnalysisUrl = nextAnalysisUrl
            self.confirmDeleteUrl = confirmDeleteUrl
        }
    }
}
