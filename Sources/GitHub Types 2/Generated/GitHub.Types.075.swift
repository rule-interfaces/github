public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reaction: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var content: GitHub.Reaction.Content
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: GitHub.NullableSimpleUser?

        public init(id: Int64, nodeId: Swift.String, content: GitHub.Reaction.Content, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: GitHub.NullableSimpleUser? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.content = content
            self.createdAt = createdAt
            self.user = user
        }
    }
}

extension GitHub.Reaction.Content {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "+1": .plusOne
            case "-1": .minusOne
            case "laugh": .laugh
            case "confused": .confused
            case "heart": .heart
            case "hooray": .hooray
            case "rocket": .rocket
            case "eyes": .eyes
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .plusOne: "+1"
        case .minusOne: "-1"
        case .laugh: "laugh"
        case .confused: "confused"
        case .heart: "heart"
        case .hooray: "hooray"
        case .rocket: "rocket"
        case .eyes: "eyes"
        case .other(let value): value
        }
    }
}

extension GitHub.Reaction {
    public enum Content: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plusOne
        case minusOne
        case laugh
        case confused
        case heart
        case hooray
        case rocket
        case eyes
        case other(Swift.String)
    }
}
