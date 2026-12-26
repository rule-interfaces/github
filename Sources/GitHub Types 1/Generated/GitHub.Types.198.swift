public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2IterationSettings: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var duration: Int64
        public var title: GitHub.ProjectsV2IterationSettings.Title
        public var completed: Bool

        public init(id: Swift.String, startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, duration: Int64, title: GitHub.ProjectsV2IterationSettings.Title, completed: Bool) {
            self.id = id
            self.startDate = startDate
            self.duration = duration
            self.title = title
            self.completed = completed
        }
    }
}

extension GitHub.ProjectsV2IterationSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Title: Hashable, Sendable, JSON.Coded {
        public var raw: Swift.String
        public var html: Swift.String

        public init(raw: Swift.String, html: Swift.String) {
            self.raw = raw
            self.html = html
        }
    }
}
