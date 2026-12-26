public import Coder
import Coder_Macros
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReactionRollup: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var totalCount: Int64
        @Named("+1")
        public var plusOne: Int64
        @Named("-1")
        public var minusOne: Int64
        public var laugh: Int64
        public var confused: Int64
        public var heart: Int64
        public var hooray: Int64
        public var eyes: Int64
        public var rocket: Int64

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            totalCount: Int64,
            plusOne: Int64,
            minusOne: Int64,
            laugh: Int64,
            confused: Int64,
            heart: Int64,
            hooray: Int64,
            eyes: Int64,
            rocket: Int64
        ) {
            self.url = url
            self.totalCount = totalCount
            self.plusOne = plusOne
            self.minusOne = minusOne
            self.laugh = laugh
            self.confused = confused
            self.heart = heart
            self.hooray = hooray
            self.eyes = eyes
            self.rocket = rocket
        }
    }
}
