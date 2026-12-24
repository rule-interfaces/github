public import JSON

extension GitHub.API.Ruleset.Detail {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("target", JSON.String()),
            JSON.Member("enforcement", JSON.String()),
            JSON.Member(
                "conditions",
                JSON.Object(
                    JSON.Member(
                        "ref_name",
                        JSON.Object(
                            JSON.Member("include", JSON.Array(JSON.String()), absent: []),
                            JSON.Member("exclude", JSON.Array(JSON.String()), absent: [])
                        ),
                        absent: ([], [])
                    )
                ),
                absent: ([], [])
            ),
            JSON.Member("rules", JSON.Array(JSON.Object(JSON.Member("type", JSON.String()))), absent: []),
            JSON.Member("current_user_can_bypass", JSON.Optional(JSON.String(), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Ruleset.Detail.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Ruleset.Detail {
        let output = try object.parse(&input)
        return GitHub.API.Ruleset.Detail(
            id: output.0,
            target: output.1,
            enforcement: output.2,
            include: output.3.0,
            exclude: output.3.1,
            rules: output.4,
            bypass: output.5
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Ruleset.Detail, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.id, output.target, output.enforcement, (output.include, output.exclude), output.rules, output.bypass),
            into: &buffer
        )
    }
}

extension GitHub.API.Ruleset.Detail: JSON.Coded {
    public static var coder: Coder { Coder() }
}
