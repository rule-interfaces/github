public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretScanningScanHistory: Hashable, Sendable, JSON.Coded {
        public var incrementalScans: [GitHub.SecretScanningScan]?
        public var patternUpdateScans: [GitHub.SecretScanningScan]?
        public var backfillScans: [GitHub.SecretScanningScan]?
        public var customPatternBackfillScans: [GitHub.SecretScanningScanHistory.CustomPatternBackfillScans]?
        public var genericSecretsBackfillScans: [GitHub.SecretScanningScan]?

        public init(
            incrementalScans: [GitHub.SecretScanningScan]? = nil,
            patternUpdateScans: [GitHub.SecretScanningScan]? = nil,
            backfillScans: [GitHub.SecretScanningScan]? = nil,
            customPatternBackfillScans: [GitHub.SecretScanningScanHistory.CustomPatternBackfillScans]? = nil,
            genericSecretsBackfillScans: [GitHub.SecretScanningScan]? = nil
        ) {
            self.incrementalScans = incrementalScans
            self.patternUpdateScans = patternUpdateScans
            self.backfillScans = backfillScans
            self.customPatternBackfillScans = customPatternBackfillScans
            self.genericSecretsBackfillScans = genericSecretsBackfillScans
        }
    }
}

extension GitHub.SecretScanningScanHistory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPatternBackfillScans: Hashable, Sendable, JSON.Coded {
        public var type: Swift.String?
        public var status: Swift.String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var patternName: Swift.String?
        public var patternScope: Swift.String?

        public init(
            type: Swift.String? = nil,
            status: Swift.String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            patternName: Swift.String? = nil,
            patternScope: Swift.String? = nil
        ) {
            self.type = type
            self.status = status
            self.completedAt = completedAt
            self.startedAt = startedAt
            self.patternName = patternName
            self.patternScope = patternScope
        }
    }
}
