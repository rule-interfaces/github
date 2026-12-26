public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopilotUsageMetricsminusOneDayReport: Hashable, Sendable, JSON.Coded {
        public var downloadLinks: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var reportDay: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(downloadLinks: [Coder::Coder.Text<IETF.RFC.`3986`.URI>], reportDay: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.downloadLinks = downloadLinks
            self.reportDay = reportDay
        }
    }
}
