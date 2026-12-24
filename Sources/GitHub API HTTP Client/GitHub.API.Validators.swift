#if HTTPClient
    import Byte
    public import Cardinal
    public import GitHub_API
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_9110
    import Synchronization

    extension GitHub.API {
        public final class Validators: Swift.Sendable {
            let limit: Cardinal
            let bound: Cardinal
            // SAFETY: a Mutex, not an actor: the store is read and written from the synchronous parts of
            // many concurrent sends and `count`; an actor would add a hop to every GitHub call, and no atomic holds a dictionary.
            let store: Mutex<Store>

            public init(limit: Cardinal = 4096, bytes bound: Cardinal = 134_217_728) {
                self.limit = limit
                self.bound = bound
                self.store = Mutex(Store())
            }
        }
    }

    extension GitHub.API.Validators {
        public var count: Cardinal {
            Cardinal(Swift.UInt(store.withLock { $0.kept.count }))
        }

        public var bytes: Cardinal {
            Cardinal(Swift.UInt(store.withLock { $0.bytes }))
        }

        public func revalidating(_ client: HTTP.Client) -> HTTP.Client {
            HTTP.Client { [self] request throws(HTTP.Client.Error) in
                guard request.method == .get else { return try await client.send(request) }
                let key = Key(target: request.target, headers: request.headers)
                let before = store.withLock { $0.answer(for: key) }
                var conditional = request
                if let before {
                    conditional.headers.remove(.ifNoneMatch)
                    conditional.headers.append(IETF.RFC.`9110`.Field(name: .ifNoneMatch, value: before.tag))
                }
                let response = try await client.send(conditional)
                if response.status == .notModified, let before { return before.answer }
                if response.status == .ok, let tag = response.headers[.etag].first {
                    let (limit, bound) = (Swift.Int(clamping: limit), Swift.Int(clamping: bound))
                    store.withLock { $0.keep(tag: tag, answer: response, for: key, limit: limit, bound: bound) }
                }
                return response
            }
        }
    }
#endif
