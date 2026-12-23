import Git
public import JSON

extension GitHub.Workflow.Trigger {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("ref", JSON.String()),
            JSON.Member("inputs", JSON.Optional(JSON.Dictionary(JSON.String()), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.Workflow.Trigger.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Workflow.Trigger {
        let output = try object.parse(&input)
        return GitHub.Workflow.Trigger(ref: try GitHub.Reading.ref(output.0), inputs: output.1 ?? [:])
    }

    public func serialize(_ output: borrowing GitHub.Workflow.Trigger, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.ref.description, output.inputs.isEmpty ? nil : output.inputs),
            into: &buffer
        )
    }
}

extension GitHub.Workflow.Trigger: JSON.Coded {
    public static var coder: Coder { Coder() }
}
