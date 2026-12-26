public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentBranchPolicy: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var nodeId: Swift.String?
        public var name: Swift.String?
        public var type: GitHub.DeploymentBranchPolicy.TypeValue?

        public init(id: Int64? = nil, nodeId: Swift.String? = nil, name: Swift.String? = nil, type: GitHub.DeploymentBranchPolicy.TypeValue? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.type = type
        }
    }
}

extension GitHub.DeploymentBranchPolicy.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch": .branch
            case "tag": .tag
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branch: "branch"
        case .tag: "tag"
        case .other(let value): value
        }
    }
}

extension GitHub.DeploymentBranchPolicy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branch
        case tag
        case other(Swift.String)
    }
}
