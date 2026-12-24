public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_3986
public import IETF_RFC_9110
import JSON

extension GitHub.API.OAuth.Exchange {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension GitHub.API.OAuth.Exchange.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = GitHub.API.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> GitHub.API.Failure {
        var attempt = input
        do throws(HTTP.Router.Error) {
            let refused = try GitHub.API.Failure.Refusal().parse(&attempt)
            input = attempt
            return refused
        } catch {
            guard error == .mismatch else { throw error }
        }
        let json: JSON
        do throws(HTTP.Router.Error) {
            json = try GitHub.API.Reading.json(input)
        } catch {
            throw .mismatch
        }
        guard json["error"].isString else { throw .mismatch }
        var uri: IETF.RFC.`3986`.URI?
        if json["error_uri"].isString {
            let text: String = String(json["error_uri"])
            do throws(JSON.Error) {
                uri = try GitHub.API.Reading.uri(text)
            } catch {
                uri = nil
            }
        }
        input.content = nil
        return .forbidden(
            .init(error: String(json["error"]), detail: json["error_description"].isString ? String(json["error_description"]) : nil, uri: uri)
        )
    }

    public func serialize(_ output: GitHub.API.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .forbidden(let denial) = output else {
            try GitHub.API.Failure.Refusal().serialize(output, into: &buffer)
            return
        }
        var members: [(String, JSON)] = [("error", .string(denial.error))]
        if let detail = denial.detail { members.append(("error_description", .string(detail))) }
        if let uri = denial.uri { members.append(("error_uri", .string("\(uri)"))) }
        buffer.status = .ok
        try GitHub.API.Reading.write(.object(members), into: &buffer)
    }
}

extension GitHub.API.OAuth.Exchange.Refusal: Swift.Hashable {}
