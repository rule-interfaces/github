public import JSON

extension GitHub.API.Items {
    public struct Coder: JSON.Coding {
        let array = JSON.Array(Item.coder)

        public init() {}
    }
}

extension GitHub.API.Items.Coder {
    public var shape: JSON.Shape { array.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Items<Item> {
        GitHub.API.Items(try array.parse(&input))
    }

    public func serialize(_ output: borrowing GitHub.API.Items<Item>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try array.serialize(output.items, into: &buffer)
    }
}

extension GitHub.API.Items.Coder: Sendable where Item.Codec: Sendable {}

extension GitHub.API.Items: JSON.Coded {
    public static var coder: Coder { Coder() }
}
