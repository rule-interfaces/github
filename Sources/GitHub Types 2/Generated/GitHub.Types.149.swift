public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoMerge: Hashable, Sendable, JSON.Coded {
        public var enabledBy: GitHub.SimpleUser
        public var mergeMethod: GitHub.AutoMerge.MergeMethod
        public var commitTitle: Swift.String
        public var commitMessage: Swift.String

        public init(enabledBy: GitHub.SimpleUser, mergeMethod: GitHub.AutoMerge.MergeMethod, commitTitle: Swift.String, commitMessage: Swift.String) {
            self.enabledBy = enabledBy
            self.mergeMethod = mergeMethod
            self.commitTitle = commitTitle
            self.commitMessage = commitMessage
        }
    }
}

extension GitHub.AutoMerge.MergeMethod {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "merge": .merge
            case "squash": .squash
            case "rebase": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "merge"
        case .squash: "squash"
        case .rebase: "rebase"
        case .other(let value): value
        }
    }
}

extension GitHub.AutoMerge {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}
