import Git
public import JSON
import Tagged

extension GitHub.API.Workflow.Summary {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("name", JSON.String()),
            JSON.Member("path", JSON.String()),
            JSON.Member("state", JSON.String())
        )

        public init() {}
    }
}

extension GitHub.API.Workflow.Summary.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Workflow.Summary {
        let output = try object.parse(&input)
        return GitHub.API.Workflow.Summary(id: .init(output.0), name: output.1, path: try GitHub.API.Reading.path(output.2), state: output.3)
    }

    public func serialize(_ output: borrowing GitHub.API.Workflow.Summary, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.id.underlying, output.name, output.path.description, output.state), into: &buffer)
    }
}

extension GitHub.API.Workflow.Summary: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.API.Workflow.Summary: GitHub.API.Listed {}
