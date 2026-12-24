public import JSON

extension GitHub.API.Ruleset {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("name", JSON.String()),
            JSON.Member("target", JSON.String()),
            JSON.Member("enforcement", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Ruleset.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Ruleset {
        let output = try object.parse(&input)
        return GitHub.API.Ruleset(id: output.0, name: output.1, target: output.2, enforcement: output.3)
    }

    public func serialize(_ output: borrowing GitHub.API.Ruleset, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.id, output.name, output.target, output.enforcement),
            into: &buffer
        )
    }
}

extension GitHub.API.Ruleset: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Ruleset: GitHub.API.Listed {}
