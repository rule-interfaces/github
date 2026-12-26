public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2FieldIterationConfiguration: Hashable, Sendable, JSON.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var duration: Int64
        public var iterations: [GitHub.ProjectsV2FieldIterationConfiguration.Iterations]?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, duration: Int64, iterations: [GitHub.ProjectsV2FieldIterationConfiguration.Iterations]? = nil) {
            self.startDate = startDate
            self.duration = duration
            self.iterations = iterations
        }
    }
}

extension GitHub.ProjectsV2FieldIterationConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Iterations: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var duration: Int64

        public init(title: Swift.String, startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, duration: Int64) {
            self.title = title
            self.startDate = startDate
            self.duration = duration
        }
    }
}
