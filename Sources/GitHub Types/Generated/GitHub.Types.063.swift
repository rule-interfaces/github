public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StarredRepository: Hashable, Sendable, JSON.Coded {
        public var starredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var repo: GitHub.Repository

        public init(starredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, repo: GitHub.Repository) {
            self.starredAt = starredAt
            self.repo = repo
        }
    }
}
