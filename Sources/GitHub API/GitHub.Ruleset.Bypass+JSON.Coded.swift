public import JSON

extension GitHub.Ruleset.Bypass {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("actor_id", JSON.Optional(GitHub.Reading.Count()), absent: .some(nil)),
            JSON.Member("actor_type", JSON.String()),
            JSON.Member("bypass_mode", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.Ruleset.Bypass.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Ruleset.Bypass {
        let output = try object.parse(&input)
        return GitHub.Ruleset.Bypass(actor: output.0, type: output.1, mode: output.2)
    }

    public func serialize(_ output: borrowing GitHub.Ruleset.Bypass, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.actor, output.type, output.mode),
            into: &buffer
        )
    }
}

extension GitHub.Ruleset.Bypass: JSON.Coded {
    public static var coder: Coder { Coder() }
}
