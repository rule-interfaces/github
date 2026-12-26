public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2FieldSingleSelectOption: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var color: GitHub.ProjectsV2FieldSingleSelectOption.Color?
        public var description: Swift.String?

        public init(name: Swift.String? = nil, color: GitHub.ProjectsV2FieldSingleSelectOption.Color? = nil, description: Swift.String? = nil) {
            self.name = name
            self.color = color
            self.description = description
        }
    }
}

extension GitHub.ProjectsV2FieldSingleSelectOption.Color {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "BLUE": .blue
            case "GRAY": .gray
            case "GREEN": .green
            case "ORANGE": .orange
            case "PINK": .pink
            case "PURPLE": .purple
            case "RED": .red
            case "YELLOW": .yellow
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .blue: "BLUE"
        case .gray: "GRAY"
        case .green: "GREEN"
        case .orange: "ORANGE"
        case .pink: "PINK"
        case .purple: "PURPLE"
        case .red: "RED"
        case .yellow: "YELLOW"
        case .other(let value): value
        }
    }
}

extension GitHub.ProjectsV2FieldSingleSelectOption {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blue
        case gray
        case green
        case orange
        case pink
        case purple
        case red
        case yellow
        case other(Swift.String)
    }
}
