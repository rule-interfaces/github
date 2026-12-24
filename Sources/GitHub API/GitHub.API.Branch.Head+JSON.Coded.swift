import Git
public import JSON
import Tagged

extension GitHub.API.Branch.Head {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("name", JSON.String()),
            JSON.Member("commit", JSON.Object(JSON.Member("sha", JSON.String()), JSON.Member("commit", JSON.Object(JSON.Member("tree", JSON.Object(JSON.Member("sha", JSON.String())))))))
        )

        public init() {}
    }
}

extension GitHub.API.Branch.Head.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Branch.Head {
        let output = try object.parse(&input)
        return GitHub.API.Branch.Head(name: .init(output.0), commit: try GitHub.API.Reading.object(output.1.0), tree: output.1.1)
    }

    public func serialize(_ output: borrowing GitHub.API.Branch.Head, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.name.underlying, (output.commit.description, output.tree)),
            into: &buffer
        )
    }
}

extension GitHub.API.Branch.Head: JSON.Coded {
    public static var coder: Coder { Coder() }
}
