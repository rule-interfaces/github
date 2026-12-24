public import JSON

extension GitHub.API.Repository.Security.Configuration {
    public struct Coder: JSON.Coding, Sendable {
        let object = JSON.Object(
            JSON.Member("id", GitHub.API.Reading.Count()),
            JSON.Member("name", JSON.String()),
            JSON.Member("enforcement", JSON.String()),
            JSON.Member("secret_scanning", GitHub.API.Repository.Security.Setting.coder),
            JSON.Member("private_vulnerability_reporting", GitHub.API.Repository.Security.Setting.coder)
        )

        public init() {}
    }
}

extension GitHub.API.Repository.Security.Configuration.Coder {
    public var shape: JSON.Shape { object.shape }

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> GitHub.API.Repository.Security.Configuration {
        let output = try object.parse(&input)
        return GitHub.API.Repository.Security.Configuration(
            id: output.0,
            name: output.1,
            enforcement: output.2,
            secretScanning: output.3,
            privateReporting: output.4
        )
    }

    public func serialize(_ output: borrowing GitHub.API.Repository.Security.Configuration, into buffer: inout [UInt8]) throws(JSON.Error) {
        try object.serialize(
            (output.id, output.name, output.enforcement, output.secretScanning, output.privateReporting),
            into: &buffer
        )
    }
}

extension GitHub.API.Repository.Security.Configuration: JSON.Coded {
    public static var coder: Coder { Coder() }
}
