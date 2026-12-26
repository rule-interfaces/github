public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableCodespaceMachine: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var displayName: Swift.String
        public var operatingSystem: Swift.String
        public var storageInBytes: Int64
        public var memoryInBytes: Int64
        public var cpus: Int64
        public var prebuildAvailability: GitHub.NullableCodespaceMachine.PrebuildAvailability?

        public init(
            name: Swift.String,
            displayName: Swift.String,
            operatingSystem: Swift.String,
            storageInBytes: Int64,
            memoryInBytes: Int64,
            cpus: Int64,
            prebuildAvailability: GitHub.NullableCodespaceMachine.PrebuildAvailability? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.operatingSystem = operatingSystem
            self.storageInBytes = storageInBytes
            self.memoryInBytes = memoryInBytes
            self.cpus = cpus
            self.prebuildAvailability = prebuildAvailability
        }
    }
}

extension GitHub.NullableCodespaceMachine.PrebuildAvailability {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "ready": .ready
            case "in_progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .ready: "ready"
        case .inProgress: "in_progress"
        case .other(let value): value
        }
    }
}

extension GitHub.NullableCodespaceMachine {
    public enum PrebuildAvailability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case ready
        case inProgress
        case other(Swift.String)
    }
}
