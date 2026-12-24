public import IETF_RFC_3986
public import IETF_RFC_7636

extension GitHub.API.OAuth {
    // UNFROZEN: an OAuth request that may gain parameters.
    public struct Authorization: Equatable, Hashable, Sendable {
        public let client: String
        public let redirect: IETF.RFC.`3986`.URI
        public let scopes: [String]
        public let state: String
        public let challenge: IETF.RFC.`7636`.Code.Challenge?

        public init(
            client: String,
            redirect: IETF.RFC.`3986`.URI,
            scopes: [String],
            state: String,
            challenge: IETF.RFC.`7636`.Code.Challenge? = nil
        ) {
            self.client = client
            self.redirect = redirect
            self.scopes = scopes
            self.state = state
            self.challenge = challenge
        }
    }
}

extension GitHub.API.OAuth.Authorization {
    public var address: IETF.RFC.`3986`.URI {
        get throws(IETF.RFC.`3986`.Error) {
            var query = Array("https://github.com/login/oauth/authorize?client_id=".utf8)
            query.reserveCapacity(512)
            Self.escape(client, into: &query)
            query.append(contentsOf: "&redirect_uri=".utf8)
            Self.escape("\(redirect)", into: &query)
            query.append(contentsOf: "&scope=".utf8)
            for (offset, scope) in scopes.enumerated() {
                if offset > 0 { query.append(contentsOf: "%20".utf8) }
                Self.escape(scope, into: &query)
            }
            query.append(contentsOf: "&state=".utf8)
            Self.escape(state, into: &query)
            if let challenge {
                for parameter in challenge.parameters {
                    query.append(UInt8(ascii: "&"))
                    query.append(contentsOf: parameter.name.utf8)
                    query.append(UInt8(ascii: "="))
                    Self.escape(parameter.value, into: &query)
                }
            }
            return try IETF.RFC.`3986`.URI(String(decoding: query, as: UTF8.self))
        }
    }

    private static func escape(_ text: String, into bytes: inout [UInt8]) {
        for byte in text.utf8 {
            let unreserved =
                (byte >= 0x30 && byte <= 0x39) || ((byte | 0x20) >= 0x61 && (byte | 0x20) <= 0x7A)
                || byte == 0x2D || byte == 0x2E || byte == 0x5F || byte == 0x7E
            if unreserved {
                bytes.append(byte)
            } else {
                bytes.append(UInt8(ascii: "%"))
                bytes.append(Self.hexadecimal(byte >> 4))
                bytes.append(Self.hexadecimal(byte & 0x0F))
            }
        }
    }

    private static func hexadecimal(_ nibble: UInt8) -> UInt8 {
        nibble < 10 ? UInt8(ascii: "0") + nibble : UInt8(ascii: "A") + nibble - 10
    }
}
