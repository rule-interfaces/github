public import JSON
import Tagged

extension GitHub.API.Repository.Summary {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("name", JSON.String()),
            JSON.Member("archived", JSON.Bool()),
            JSON.Member("disabled", JSON.Bool()),
            JSON.Member("fork", JSON.Bool()),
            JSON.Member("visibility", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Summary.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Summary {
        let output = try object.parse(&input)
        guard let visibility = GitHub.API.Repository.Visibility(rawValue: output.5) else {
            throw .typeMismatch(expected: "visibility", got: output.5)
        }
        return GitHub.API.Repository.Summary(
            id: .init(output.0),
            name: .init(output.1),
            archived: output.2,
            disabled: output.3,
            fork: output.4,
            visibility: visibility
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Summary, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.id.underlying, output.name.underlying, output.archived, output.disabled, output.fork, output.visibility.rawValue),
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Summary: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Repository.Summary: GitHub.API.Listed {}

extension GitHub.API.Repository.Summary: Identifiable {}
