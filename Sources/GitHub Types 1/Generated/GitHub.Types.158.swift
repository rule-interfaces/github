public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergedUpstream: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?
        public var mergeType: GitHub.MergedUpstream.MergeType?
        public var baseBranch: Swift.String?

        public init(message: Swift.String? = nil, mergeType: GitHub.MergedUpstream.MergeType? = nil, baseBranch: Swift.String? = nil) {
            self.message = message
            self.mergeType = mergeType
            self.baseBranch = baseBranch
        }
    }
}

extension GitHub.MergedUpstream.MergeType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "fast-forward": .fastForward
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "merge"
        case .fastForward: "fast-forward"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension GitHub.MergedUpstream {
    public enum MergeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case fastForward
        case none
        case other(Swift.String)
    }
}
