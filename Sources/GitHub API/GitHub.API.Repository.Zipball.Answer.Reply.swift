import Byte
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_3986
public import IETF_RFC_9110

extension GitHub.API.Repository.Zipball.Answer {
    @frozen public struct Reply: Sendable {
        public init() {}
    }
}

extension GitHub.API.Repository.Zipball.Answer.Reply: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = GitHub.API.Repository.Zipball.Answer

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> GitHub.API.Repository.Zipball.Answer {
        defer { input.content = nil }
        guard input.status.code == 301 || input.status.code == 302 || input.status.code == 307 else {
            return .bytes(input.content ?? [])
        }
        guard let location = input.headers[Self.location].first?.text, location.hasPrefix("https://") else { throw .malformed }
        do throws(IETF.RFC.`3986`.Error) {
            return .moved(try IETF.RFC.`3986`.URI(location))
        } catch {
            throw .malformed
        }
    }

    public func serialize(_ output: GitHub.API.Repository.Zipball.Answer, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        switch output {
        case .bytes(let bytes):
            buffer.content = bytes

        case .moved(let uri):
            buffer.status = .found
            buffer.content = nil
            do throws(IETF.RFC.`9110`.Field.Error) {
                buffer.headers.append(IETF.RFC.`9110`.Field(name: Self.location, value: try .init("\(uri)")))
            } catch {
                throw .unprintable
            }
        }
    }
}

extension GitHub.API.Repository.Zipball.Answer.Reply {
    static var location: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Location") }
}

extension GitHub.API.Repository.Zipball.Answer.Reply: Swift.Hashable {}
