public import JSON

extension GitHub.Language {
    public struct Coder: JSON.Coding, Sendable {
        let text = JSON.String()

        public init() {}
    }
}

extension GitHub.Language.Coder {
    public var shape: JSON.Shape { text.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.Language {
        GitHub.Language(name: try text.parse(&input))
    }

    public func serialize(_ output: borrowing GitHub.Language, into buffer: inout [UInt8]) throws(JSON.Error) {
        try text.serialize(output.name, into: &buffer)
    }
}

extension GitHub.Language: JSON.Coded {
    public static var coder: Coder { Coder() }
}

extension GitHub.Language.Coder: Swift.Hashable {}
