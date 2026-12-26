public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsHostedRunnerCuratedImage: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var platform: Swift.String
        public var sizeGb: Int64
        public var displayName: Swift.String
        public var source: GitHub.ActionsHostedRunnerCuratedImage.Source

        public init(id: Swift.String, platform: Swift.String, sizeGb: Int64, displayName: Swift.String, source: GitHub.ActionsHostedRunnerCuratedImage.Source) {
            self.id = id
            self.platform = platform
            self.sizeGb = sizeGb
            self.displayName = displayName
            self.source = source
        }
    }
}

extension GitHub.ActionsHostedRunnerCuratedImage.Source {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "github": .github
            case "partner": .partner
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .github: "github"
        case .partner: "partner"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsHostedRunnerCuratedImage {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case partner
        case custom
        case other(Swift.String)
    }
}
