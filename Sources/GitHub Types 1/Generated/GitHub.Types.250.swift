public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleMergeQueue: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleMergeQueue.TypeValue
        public var parameters: GitHub.RepositoryRuleMergeQueue.Parameters?

        public init(parameters: GitHub.RepositoryRuleMergeQueue.Parameters? = nil) {
            self.parameters = parameters
            self.type = .mergeQueue
        }

        private init(type: GitHub.RepositoryRuleMergeQueue.TypeValue, parameters: GitHub.RepositoryRuleMergeQueue.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.RepositoryRuleMergeQueue.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleMergeQueue.Parameters.GroupingStrategy {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "ALLGREEN": .allgreen
            case "HEADGREEN": .headgreen
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .allgreen: "ALLGREEN"
        case .headgreen: "HEADGREEN"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleMergeQueue.Parameters.MergeMethod {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "MERGE": .merge
            case "SQUASH": .squash
            case "REBASE": .rebase
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .merge: "MERGE"
        case .squash: "SQUASH"
        case .rebase: "REBASE"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryRuleMergeQueue.Parameters {
    public enum GroupingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allgreen
        case headgreen
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleMergeQueue.Parameters {
    public enum MergeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merge
        case squash
        case rebase
        case other(Swift.String)
    }
}

extension GitHub.RepositoryRuleMergeQueue {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mergeQueue = "merge_queue"
    }
}

extension GitHub.RepositoryRuleMergeQueue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var checkResponseTimeoutMinutes: Int64
        public var groupingStrategy: GitHub.RepositoryRuleMergeQueue.Parameters.GroupingStrategy
        public var maxEntriesToBuild: Int64
        public var maxEntriesToMerge: Int64
        public var mergeMethod: GitHub.RepositoryRuleMergeQueue.Parameters.MergeMethod
        public var minEntriesToMerge: Int64
        public var minEntriesToMergeWaitMinutes: Int64

        public init(
            checkResponseTimeoutMinutes: Int64,
            groupingStrategy: GitHub.RepositoryRuleMergeQueue.Parameters.GroupingStrategy,
            maxEntriesToBuild: Int64,
            maxEntriesToMerge: Int64,
            mergeMethod: GitHub.RepositoryRuleMergeQueue.Parameters.MergeMethod,
            minEntriesToMerge: Int64,
            minEntriesToMergeWaitMinutes: Int64
        ) {
            self.checkResponseTimeoutMinutes = checkResponseTimeoutMinutes
            self.groupingStrategy = groupingStrategy
            self.maxEntriesToBuild = maxEntriesToBuild
            self.maxEntriesToMerge = maxEntriesToMerge
            self.mergeMethod = mergeMethod
            self.minEntriesToMerge = minEntriesToMerge
            self.minEntriesToMergeWaitMinutes = minEntriesToMergeWaitMinutes
        }
    }
}
