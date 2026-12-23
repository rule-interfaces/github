#if App
    internal import Byte
    internal import GitHub_API
    internal import IETF_RFC_4648
    internal import IETF_RFC_8017

    extension GitHub.App {

        struct Assertion {
            let compact: Swift.String
        }
    }

    extension GitHub.App.Assertion {

        static let backdate: Swift.Int64 = 60
        static let lifetime: Swift.Int64 = 540
    }

    extension GitHub.App.Assertion {

        init(
            identity: Swift.String,
            key: IETF.RFC.`8017`.PrivateKey,
            now: Swift.Int64
        ) throws(GitHub.App.Error) {
            let issued = now - Self.backdate
            let expires = issued + Self.lifetime
            let signed = Self.signingInput(
                header: #"{"alg":"RS256","typ":"JWT"}"#,
                claims: #"{"iat":\#(issued),"exp":\#(expires),"iss":"\#(identity)"}"#
            )
            guard let signature = IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).sign(Swift.Array(signed.utf8), key: key) else {
                throw .signing("the key is too short for RS256")
            }
            self.compact = signed + "." + signature.map(Byte.init(bitPattern:)).base64.url.encoded()
        }

        static func signingInput(header: Swift.String, claims: Swift.String) -> Swift.String {
            [Byte](utf8: header).base64.url.encoded()
                + "." + [Byte](utf8: claims).base64.url.encoded()
        }
    }
#endif
