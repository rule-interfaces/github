public import JSON

extension GitHub.API.Branch.Comparison.File {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("filename", JSON.String()),
            JSON.Member("previous_filename", JSON.Optional(JSON.String(), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Branch.Comparison.File.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Branch.Comparison.File {
        let output = try object.parse(&input)
        return GitHub.API.Branch.Comparison.File(name: output.0, previous: output.1)
    }

    public func serialize(_ output: borrowing GitHub.API.Branch.Comparison.File, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize((output.name, output.previous), into: &buffer)
    }
}

extension GitHub.API.Branch.Comparison.File: JSON.Coded {
    public static var coder: Coder { Coder() }
}
