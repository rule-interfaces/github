#if HTTPClient
    import Byte
    import Cardinal
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension GitHub.API.Validators {
        @Suite(.timeLimit(.minutes(1)))
        struct Revalidating {}
    }

    extension GitHub.API.Validators.Revalidating {
        final class Sent: Swift.Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let tags = Mutex<[Swift.String?]>([])
        }

        @Test(.timeLimit(.minutes(1)))
        func `a second identical read sends If-None-Match and gives back the kept answer on 304`() async throws {
            let sent = Sent()
            let http = HTTP.Client.answered { request in
                let tag = request.headers[.ifNoneMatch].first?.text
                sent.tags.withLock { $0.append(tag) }
                guard tag == nil else { return .init(status: .notModified, content: nil) }
                return .init(
                    status: .ok,
                    headers: [IETF.RFC.`9110`.Field(name: .etag, value: .init(unchecked: "\"a1\""))],
                    content: [Byte](utf8: "[1]")
                )
            }
            let validators = GitHub.API.Validators()
            let client = validators.revalidating(http)
            let request = IETF.RFC.`9110`.Message.Request<[Byte]>(method: .get, target: .init(unchecked: "/repos/o/r/commits/main/check-runs"))

            let first = try await client.send(request)
            let second = try await client.send(request)

            #expect(sent.tags.withLock { $0 } == [nil, "\"a1\""])
            #expect(first.status == .ok)
            #expect(second.status == .ok)
            #expect(second.content == [Byte](utf8: "[1]"))
            #expect(validators.count == 1 as Cardinal)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a write is sent as it is and keeps nothing`() async throws {
            let sent = Sent()
            let http = HTTP.Client.answered { request in
                sent.tags.withLock { $0.append(request.headers[.ifNoneMatch].first?.text) }
                return .init(status: .ok, headers: [IETF.RFC.`9110`.Field(name: .etag, value: .init(unchecked: "\"b\""))], content: nil)
            }
            let validators = GitHub.API.Validators()
            let client = validators.revalidating(http)
            let request = IETF.RFC.`9110`.Message.Request<[Byte]>(method: .post, target: .init(unchecked: "/repos/o/r/issues/1/comments"))

            _ = try await client.send(request)
            _ = try await client.send(request)

            #expect(sent.tags.withLock { $0 } == [nil, nil])
            #expect(validators.count == 0 as Cardinal)
        }

        static func answering(_ size: Swift.Int, noting sent: Sent) -> HTTP.Client {
            HTTP.Client.answered { request in
                let tag = request.headers[.ifNoneMatch].first?.text
                sent.tags.withLock { $0.append(tag) }
                guard tag == nil else { return .init(status: .notModified, content: nil) }
                return .init(
                    status: .ok,
                    headers: [IETF.RFC.`9110`.Field(name: .etag, value: .init(unchecked: "\"s\""))],
                    content: [Byte](utf8: Swift.String(repeating: "x", count: size))
                )
            }
        }

        static func request(_ number: Swift.Int) -> IETF.RFC.`9110`.Message.Request<[Byte]> {
            .init(method: .get, target: .init(unchecked: "/repos/o/r/compare/\(number)...main"))
        }

        @Test
        func `the kept answers stay within the bytes given, and the one used longest ago goes first`() async throws {
            let sent = Sent()
            let validators = GitHub.API.Validators(bytes: 16_384)
            let client = validators.revalidating(Self.answering(1_024, noting: sent))

            for number in 0..<64 {
                _ = try await client.send(Self.request(number))
                _ = try await client.send(Self.request(0))
                #expect(validators.bytes <= 16_384 as Cardinal)
            }
            sent.tags.withLock { $0.removeAll() }
            _ = try await client.send(Self.request(0))
            _ = try await client.send(Self.request(1))

            #expect(sent.tags.withLock { $0 } == ["\"s\"", nil])
        }

        @Test
        func `an answer larger than an eighth of the bytes is not kept`() async throws {
            let validators = GitHub.API.Validators(bytes: 8_192)
            let client = validators.revalidating(Self.answering(4_096, noting: Sent()))

            _ = try await client.send(Self.request(0))

            #expect(validators.count == 0 as Cardinal)
            #expect(validators.bytes == 0 as Cardinal)
        }
    }
#endif
