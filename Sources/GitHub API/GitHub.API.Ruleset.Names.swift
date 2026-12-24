import JSON

extension GitHub.API.Ruleset {
    struct Names: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("include", JSON.Array(JSON.String())),
            JSON.Member("exclude", JSON.Array(JSON.String()), absent: [])
        )
    }
}

extension GitHub.API.Ruleset.Names {
    var shape: JSON.Shape { object.shape }

    func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> [String] {
        let output = try object.parse(&input)
        guard output.1.isEmpty else { throw .typeMismatch(expected: "no excluded name", got: "\(output.1)") }
        return output.0
    }

    func serialize(_ output: borrowing [String], into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((copy output, []), into: &buffer)
    }
}
