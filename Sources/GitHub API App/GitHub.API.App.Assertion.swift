#if App
    internal import Byte
    internal import GitHub_API
    internal import IETF_RFC_7515
    internal import IETF_RFC_7518
    internal import IETF_RFC_8017

    extension GitHub.API.App {

        struct Assertion {
            let compact: Swift.String
        }
    }

    extension GitHub.API.App.Assertion {

        static let backdate: Swift.Int64 = 60
        static let lifetime: Swift.Int64 = 540
    }

    extension GitHub.API.App.Assertion {

        init(
            identity: Swift.String,
            key: IETF.RFC.`8017`.PrivateKey,
            now: Swift.Int64
        ) throws(GitHub.API.App.Error) {
            let issued = now - Self.backdate
            let expires = issued + Self.lifetime
            let claims = #"{"iat":\#(issued),"exp":\#(expires),"iss":"\#(identity)"}"#
            do throws(IETF.RFC.`7518`.Error) {
                let signer = try IETF.RFC.`7518`.Signer(.rs256, key: key)
                self.compact = try Self.unsigned(claims: claims).signed(by: signer).description
            } catch {
                throw .signing("\(error)")
            }
        }

        static func unsigned(claims: Swift.String) throws(IETF.RFC.`7518`.Error) -> IETF.RFC.`7515`.JWS {
            do throws(IETF.RFC.`7515`.Error) {
                let header = try IETF.RFC.`7515`.Header(algorithm: IETF.RFC.`7518`.Algorithm.rs256.description, type: "JWT")
                return IETF.RFC.`7515`.JWS(header: header, payload: [Byte](utf8: claims))
            } catch {
                throw .unsupported(.rs256)
            }
        }
    }
#endif
