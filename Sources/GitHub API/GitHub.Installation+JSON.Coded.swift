public import JSON
import Tagged

extension GitHub.Installation {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(JSON.Member("id", GitHub.Reading.Count()))

        public init() {}
    }
}

extension GitHub.Installation.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Installation {
        GitHub.Installation(id: .init(try object.parse(&input)))
    }

    public func serialize(_ output: borrowing GitHub.Installation, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(output.id.underlying, into: &buffer)
    }
}

extension GitHub.Installation: JSON.Coded {
    public static var coder: Coder { Coder() }
}
