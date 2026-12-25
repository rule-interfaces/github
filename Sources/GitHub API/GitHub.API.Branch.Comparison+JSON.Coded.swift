import Cardinal
public import JSON

extension GitHub.API.Branch.Comparison {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("ahead_by", JSON.Number<Int>()),
            JSON.Member("behind_by", JSON.Number<Int>()),
            JSON.Member("files", JSON.Optional(JSON.Array(GitHub.API.Branch.Comparison.File.coder), nulls: .omitted), absent: .some(nil))
        )

        public init() {}
    }
}

extension GitHub.API.Branch.Comparison.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Branch.Comparison {
        let output = try object.parse(&input)
        return GitHub.API.Branch.Comparison(ahead: try GitHub.API.Reading.count(output.0), behind: try GitHub.API.Reading.count(output.1), files: output.2)
    }

    public func serialize(_ output: borrowing GitHub.API.Branch.Comparison, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (Int(clamping: output.ahead), Int(clamping: output.behind), output.files),
            into: &buffer
        )
    }
}

extension GitHub.API.Branch.Comparison: JSON.Coded {
    public static var coder: Coder { Coder() }
}
