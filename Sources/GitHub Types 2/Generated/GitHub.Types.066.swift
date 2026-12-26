public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDispatchResponse: Hashable, Sendable, JSON.Coded {
        public var workflowRunId: Int64
        public var runUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(workflowRunId: Int64, runUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.workflowRunId = workflowRunId
            self.runUrl = runUrl
            self.htmlUrl = htmlUrl
        }
    }
}
