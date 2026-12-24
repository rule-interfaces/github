import Git
import IETF_RFC_3339
public import JSON

extension GitHub.API.Commit {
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

extension GitHub.API.Commit.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Commit {
        let output = try object.parse(&input)
        return GitHub.API.Commit(
            sha: try GitHub.API.Reading.object(output.0),
            node: output.1,
            parents: output.2,
            message: output.3.0,
            author: output.3.1,
            committed: try GitHub.API.Reading.time(output.3.2)
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Commit, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.sha.description, output.node, output.parents, (output.message, output.author, GitHub.API.Reading.text(output.committed))),
            into: &buffer
        )
    }
}

extension GitHub.API.Commit: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Commit: GitHub.API.Listed {}
