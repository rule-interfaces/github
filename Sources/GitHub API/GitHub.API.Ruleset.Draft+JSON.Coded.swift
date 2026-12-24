public import JSON

extension GitHub.API.Ruleset.Draft {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("name", JSON.String()),
            JSON.Member("target", JSON.String()),
            JSON.Member("enforcement", JSON.String()),
            JSON.Member("bypass_actors", JSON.Array(GitHub.API.Ruleset.Bypass.coder)),
            JSON.Member(
                "conditions",
                JSON.Object(
                    JSON.Member("ref_name", GitHub.API.Ruleset.Names()),
                    JSON.Member("repository_name", JSON.Optional(GitHub.API.Ruleset.Names(), nulls: .omitted), absent: .some(nil))
                )
            ),
            JSON.Member("rules", JSON.Array(JSON.Object(JSON.Member("type", JSON.String()))))
        )

        public init() {}
    }
}

extension GitHub.API.Ruleset.Draft.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Ruleset.Draft {
        let output = try object.parse(&input)
        return GitHub.API.Ruleset.Draft(
            name: output.0,
            target: output.1,
            enforcement: output.2,
            refs: output.4.0,
            repositories: output.4.1,
            rules: output.5,
            bypass: output.3
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Ruleset.Draft, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.name, output.target, output.enforcement, output.bypass, (output.refs, output.repositories), output.rules),
            into: &buffer
        )
    }
}

extension GitHub.API.Ruleset.Draft: JSON.Coded {
    public static var coder: Coder { Coder() }
}
