import Git
import IETF_RFC_3339
public import JSON

extension GitHub.Commit {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("sha", JSON.String()),
            JSON.Member("node_id", JSON.String()),
            JSON.Member("parents", JSON.Array(JSON.Object(JSON.Member("sha", JSON.String())))),
            JSON.Member(
                "commit",
                JSON.Object(
                    JSON.Member("message", JSON.String()),
                    JSON.Member("author", JSON.Object(JSON.Member("name", JSON.String()))),
                    JSON.Member("committer", JSON.Object(JSON.Member("date", JSON.String())))
                )
            )
        )

        public init() {}
    }
}

extension GitHub.Commit.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Commit {
        let output = try object.parse(&input)
        return GitHub.Commit(
            sha: try GitHub.Reading.object(output.0),
            node: output.1,
            parents: output.2,
            message: output.3.0,
            author: output.3.1,
            committed: try GitHub.Reading.time(output.3.2)
        )
    }

    public func serialize(_ output: borrowing GitHub.Commit, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.sha.description, output.node, output.parents, (output.message, output.author, GitHub.Reading.text(output.committed))),
            into: &buffer
        )
    }
}

extension GitHub.Commit: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.Commit: GitHub.Listed {}
