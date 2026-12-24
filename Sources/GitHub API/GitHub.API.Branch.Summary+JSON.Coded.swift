import Git
public import JSON
import Tagged

extension GitHub.API.Branch.Summary {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("name", JSON.String()),
            JSON.Member("commit", JSON.Object(JSON.Member("sha", JSON.String()))),
            JSON.Member("protected", JSON.Bool(), absent: false)
        )

        public init() {}
    }
}

extension GitHub.API.Branch.Summary.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Branch.Summary {
        let output = try object.parse(&input)
        return GitHub.API.Branch.Summary(name: .init(output.0), commit: try GitHub.API.Reading.object(output.1), protected: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Branch.Summary, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.name.underlying, output.commit.description, output.protected),
            into: &buffer
        )
    }
}

extension GitHub.API.Branch.Summary: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Branch.Summary: GitHub.API.Listed {}
