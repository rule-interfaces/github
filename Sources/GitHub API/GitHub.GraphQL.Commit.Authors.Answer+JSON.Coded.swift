public import JSON

extension GitHub.GraphQL.Commit.Authors.Answer {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member(
                "data",
                JSON.Optional(JSON.Object(JSON.Member("nodes", JSON.Array(GitHub.GraphQL.Commit.Authorship.coder)))),
                absent: .some(nil)
            ),
            JSON.Member("errors", JSON.Optional(GitHub.API.Reading.Present(), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.GraphQL.Commit.Authors.Answer.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.GraphQL.Commit.Authors.Answer {
        let output = try object.parse(&input)
        guard output.1 != true else { throw .typeMismatch(expected: "data", got: "errors") }
        guard let commits = output.0 else { throw .typeMismatch(expected: "data", got: "null") }
        return GitHub.GraphQL.Commit.Authors.Answer(commits: commits)
    }

    public func serialize(_ output: borrowing GitHub.GraphQL.Commit.Authors.Answer, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.commits, nil), into: &buffer)
    }
}

extension GitHub.GraphQL.Commit.Authors.Answer: JSON.Coded {
    public static var coder: Coder { Coder() }
}
