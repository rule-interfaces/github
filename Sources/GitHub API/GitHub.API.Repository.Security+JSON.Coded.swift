public import JSON

extension GitHub.API.Repository.Security {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("secret_scanning", JSON.Object(JSON.Member("status", JSON.String())))
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Security.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Security {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Security(isScanning: output == "enabled")
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Security, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            output.isScanning ? "enabled" : "disabled",
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Security: JSON.Coded {
    public static var coder: Coder { Coder() }
}
