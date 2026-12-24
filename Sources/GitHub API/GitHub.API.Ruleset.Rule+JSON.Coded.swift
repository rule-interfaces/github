public import JSON

extension GitHub.API.Ruleset.Rule {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("type", JSON.String()),
            JSON.Member("ruleset_id", GitHub.API.Reading.Count())
        )

        public init() {}
    }
}

extension GitHub.API.Ruleset.Rule.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Ruleset.Rule {
        let output = try object.parse(&input)
        return GitHub.API.Ruleset.Rule(type: output.0, ruleset: output.1)
    }

    public func serialize(_ output: borrowing GitHub.API.Ruleset.Rule, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.type, output.ruleset),
            into: &buffer
        )
    }
}

extension GitHub.API.Ruleset.Rule: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Ruleset.Rule: GitHub.API.Listed {}
