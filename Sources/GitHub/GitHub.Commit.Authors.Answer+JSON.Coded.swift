public import JSON

extension GitHub.Commit.Authors.Answer {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member(
                "data",
                JSON.Optional(JSON.Object(JSON.Member("nodes", JSON.Array(GitHub.Commit.Authorship.coder)))),
                absent: .some(nil)
            ),
            JSON.Member("errors", JSON.Optional(GitHub.Reading.Present(), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.Commit.Authors.Answer.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Commit.Authors.Answer {
        let output = try object.parse(&input)
        guard output.1 != true else { throw .typeMismatch(expected: "data", got: "errors") }
        guard let commits = output.0 else { throw .typeMismatch(expected: "data", got: "null") }
        return GitHub.Commit.Authors.Answer(commits: commits)
    }

    public func serialize(_ output: borrowing GitHub.Commit.Authors.Answer, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.commits, nil), into: &buffer)
    }
}

extension GitHub.Commit.Authors.Answer: JSON.Coded {
    public static var coder: Coder { Coder() }
}
