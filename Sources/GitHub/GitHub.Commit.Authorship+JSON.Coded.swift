import Git
public import JSON

extension GitHub.Commit.Authorship {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("oid", JSON.String()),
            JSON.Member(
                "authors",
                JSON.Object(
                    JSON.Member("totalCount", JSON.Number<Int>()),
                    JSON.Member("nodes", JSON.Array(GitHub.Commit.Author.coder))
                )
            )
        )

        public init() {}
    }
}

extension GitHub.Commit.Authorship.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Commit.Authorship {
        let output = try object.parse(&input)
        guard output.1.0 == output.1.1.count else {
            throw .typeMismatch(expected: "\(output.1.0) authors", got: "\(output.1.1.count)")
        }
        return GitHub.Commit.Authorship(sha: try GitHub.Reading.object(output.0), authors: output.1.1)
    }

    public func serialize(_ output: borrowing GitHub.Commit.Authorship, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.sha.description, (output.authors.count, output.authors)), into: &buffer)
    }
}

extension GitHub.Commit.Authorship: JSON.Coded {
    public static var coder: Coder { Coder() }
}
