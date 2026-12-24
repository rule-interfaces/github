public import JSON

extension GitHub.API.Installation.Permissions {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("permissions", JSON.Optional(JSON.Dictionary(JSON.String()), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Installation.Permissions.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Installation.Permissions {
        let parsed = try object.parse(&input)
        let levels = parsed ?? [:]
        return GitHub.API.Installation.Permissions(levels.map { GitHub.API.Installation.Permission(name: $0.key, level: $0.value) }.sorted())
    }

    public func serialize(_ output: borrowing GitHub.API.Installation.Permissions, into buffer: inout [UInt8]) throws(JSON.Error) {
        let levels = Swift.Dictionary(output.granted.map { ($0.name, $0.level) }, uniquingKeysWith: { _, last in last })
        try object.serialize(levels.isEmpty ? nil : levels, into: &buffer)
    }
}

extension GitHub.API.Installation.Permissions: JSON.Coded {
    public static var coder: Coder { Coder() }
}
