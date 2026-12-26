public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCrossReferencedEvent: Hashable, Sendable, JSON.Coded {
        public var event: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var source: GitHub.TimelineCrossReferencedEvent.Source
        public var actor: GitHub.SimpleUser?

        public init(
            event: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            source: GitHub.TimelineCrossReferencedEvent.Source,
            actor: GitHub.SimpleUser? = nil
        ) {
            self.event = event
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.source = source
            self.actor = actor
        }
    }
}

extension GitHub.TimelineCrossReferencedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String?
        public var issue: GitHub.Issue?

        public init(type: Swift.String? = nil, issue: GitHub.Issue? = nil) {
            self.type = type
            self.issue = issue
        }
    }
}
