#if App
    public import File_System
    public import GitHub_API
    internal import IETF_RFC_5958
    internal import IETF_RFC_7468
    public import IETF_RFC_8017
    internal import ISO_8824_1
    internal import ISO_8825_1

    extension GitHub.API.App {

        // UNFROZEN: the places a key is read from may grow.
        public enum Key: Sendable, Equatable {

            case value(IETF.RFC.`8017`.PrivateKey)

            case file(File)

            case keychain(service: Swift.String)
        }
    }

    extension GitHub.API.App.Key {

        public init(pem text: some StringProtocol) throws(GitHub.API.App.Error) {
            self = .value(try Self.parse(text))
        }
    }

    extension GitHub.API.App.Key {

        func signing() throws(GitHub.API.App.Error) -> IETF.RFC.`8017`.PrivateKey {
            switch self {
            case .value(let key):
                return key

            case .file(let file):
                guard file.stat.exists else {
                    throw .key("the configured signing key \(file.path) does not exist")
                }
                return try Self.parse(try GitHub.API.App.read(file))

            case .keychain(let service):
                return try Self.parse(try GitHub.API.App.Keychain.secret(service: service))
            }
        }

        static func parse(_ text: some StringProtocol) throws(GitHub.API.App.Error) -> IETF.RFC.`8017`.PrivateKey {
            let message: IETF.RFC.`7468`.Message
            do throws(IETF.RFC.`7468`.Error) {
                message = try IETF.RFC.`7468`.Message(ascii: text)
            } catch {
                throw .malformedKey
            }
            do throws(ISO.`8824`.`1`.Error) {
                switch message.label.description {
                case "RSA PRIVATE KEY":
                    return try IETF.RFC.`8017`.PrivateKey(derEncoded: message.contents)

                case IETF.RFC.`7468`.Label.privateKey.description:
                    return try IETF.RFC.`8017`.PrivateKey(derEncoded: try IETF.RFC.`5958`.OneAsymmetricKey(derEncoded: message.contents).privateKey)

                default:
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "not an RSA private key")
                }
            } catch {
                throw .malformedKey
            }
        }
    }

    extension GitHub.API.App.Key: Swift.CustomStringConvertible {
        public var description: Swift.String {
            switch self {
            case .value: "GitHub.API.App.Key.value(redacted)"
            case .file(let file): "GitHub.API.App.Key.file(\(file.path))"
            case .keychain(let service): "GitHub.API.App.Key.keychain(\(service))"
            }
        }
    }

    extension GitHub.API.App.Key: Swift.CustomDebugStringConvertible {
        public var debugDescription: Swift.String { description }
    }

    extension GitHub.API.App.Key: Swift.CustomReflectable {
        public var customMirror: Swift.Mirror { Swift.Mirror(self, children: [:]) }
    }

    extension GitHub.API.App.Key: Swift.Hashable {}
#endif
