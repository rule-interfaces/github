public import GitHub
public import GitHub_Types_1
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeScanningAlertInstanceList: Hashable, Sendable, JSON.Coded {
        public var ref: Swift.String?
        public var analysisKey: Swift.String?
        public var environment: Swift.String?
        public var category: Swift.String?
        public var state: GitHub.CodeScanningAlertInstanceList.State?
        public var commitSha: Swift.String?
        public var message: GitHub.CodeScanningAlertInstanceList.Message?
        public var location: GitHub.CodeScanningAlertLocation?
        public var htmlUrl: Swift.String?
        public var classifications: [GitHub.CodeScanningAlertInstanceList.Classifications?]?

        public init(
            ref: Swift.String? = nil,
            analysisKey: Swift.String? = nil,
            environment: Swift.String? = nil,
            category: Swift.String? = nil,
            state: GitHub.CodeScanningAlertInstanceList.State? = nil,
            commitSha: Swift.String? = nil,
            message: GitHub.CodeScanningAlertInstanceList.Message? = nil,
            location: GitHub.CodeScanningAlertLocation? = nil,
            htmlUrl: Swift.String? = nil,
            classifications: [GitHub.CodeScanningAlertInstanceList.Classifications?]? = nil
        ) {
            self.ref = ref
            self.analysisKey = analysisKey
            self.environment = environment
            self.category = category
            self.state = state
            self.commitSha = commitSha
            self.message = message
            self.location = location
            self.htmlUrl = htmlUrl
            self.classifications = classifications
        }
    }
}

extension GitHub.CodeScanningAlertInstanceList.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "open": .open
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .open: "open"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertInstanceList.Classifications {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "source": .source
            case "generated": .generated
            case "test": .test
            case "library": .library
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .source: "source"
        case .generated: "generated"
        case .test: "test"
        case .library: "library"
        case .other(let value): value
        }
    }
}

extension GitHub.CodeScanningAlertInstanceList {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case fixed
        case other(Swift.String)
    }
}

extension GitHub.CodeScanningAlertInstanceList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var text: Swift.String?

        public init(text: Swift.String? = nil) {
            self.text = text
        }
    }
}

extension GitHub.CodeScanningAlertInstanceList {
    public enum Classifications: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case source
        case generated
        case test
        case library
        case other(Swift.String)
    }
}
