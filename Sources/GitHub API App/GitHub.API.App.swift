#if App
    internal import Byte
    internal import Either
    private import Environment
    public import File_System
    public import GitHub_API

    extension GitHub.API {

        // UNFROZEN: a configuration that may gain settings.
        public struct App: Sendable {

            public let identity: Swift.String

            public let key: Key

            public let directory: File.Directory

            public init(identity: Swift.String, key: Key, directory: File.Directory) {
                self.identity = identity
                self.key = key
                self.directory = directory
            }
        }
    }

    extension GitHub.API.App {

        public static func resolve(
            identity argument: Swift.String?,
            keyPath: File.Path?,
            name: File.Path.Component
        ) throws(Error) -> Self {
            let directory = try configurationDirectory(named: name)
            let service = name.description

            let key: Key
            if let keyPath {
                key = .file(File(keyPath))
            } else if let value = Environment.read(Variable.key), !value.isEmpty {
                do throws(Path::Path.Error) {
                    key = .file(File(try File.Path(value)))
                } catch {
                    throw .key("the signing key path \(value) is not a usable path")
                }
            } else {
                key = .keychain(service: service)
            }

            let identity: Swift.String
            if let argument, !argument.isEmpty {
                identity = argument
            } else if let value = Environment.read(Variable.identity), !value.isEmpty {
                identity = value
            } else if case .keychain = key {
                identity = try Keychain.identity(service: service)
            } else {
                throw .identity
            }
            guard identity.allSatisfy(\.isNumber) else { throw .identity }

            return .init(identity: identity, key: key, directory: directory)
        }

        static func configurationDirectory(
            named name: File.Path.Component
        ) throws(Error)
            -> File.Directory
        {
            guard let home = Environment.read("HOME"), !home.isEmpty else {
                throw .key("HOME is not available, so the token cache directory cannot be resolved")
            }
            let root: File.Directory
            do throws(Path::Path.Error) {
                root = try File.Directory(validating: home)
            } catch {
                throw .key("HOME is not a usable path")
            }
            return root[directory: File.Path.Component(unchecked: ".config")][directory: name]
        }

        static func read(_ file: File) throws(Error) -> Swift.String {
            do throws(Either<File.System.Read.Full.Error, Never>) {
                return try file.read.full { bytes in
                    var storage = [Byte]()
                    storage.reserveCapacity(bytes.count)
                    for index in bytes.indices { storage.append(bytes[index]) }
                    return Swift.String(decoding: storage, as: Swift.UTF8.self)
                }
            } catch {
                throw .unreadable
            }
        }

        static func validate(_ owner: Swift.String) throws(Error) {
            guard
                !owner.isEmpty, owner.count <= 39,
                owner.allSatisfy({ $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "-") }),
                owner.first != "-",
                owner.last != "-"
            else {
                throw .owner("an owner must be a GitHub login; got \(owner)")
            }
        }
    }

    extension GitHub.API.App: Swift.Hashable {}
#endif
