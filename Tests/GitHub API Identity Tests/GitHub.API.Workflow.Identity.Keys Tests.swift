#if Identity
    import Byte
    import Git
    import GitHub_API
    import GitHub_API_Identity
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Time

    @Suite struct `GitHub.API.Workflow.Identity.Keys Tests` {
        typealias Identity = GitHub.API.Workflow.Identity

        final class World: Sendable {
            // SAFETY: Mutex: the clock a test sets is read from a synchronous closure, where no actor can be asked.
            let reads = Mutex(0)
            // SAFETY: Mutex: as above.
            let seconds = Mutex<Int64>(1_800_000_000)
            // SAFETY: Mutex: as above.
            let status = Mutex<IETF.RFC.`9110`.Status>(.ok)

            func keys(control: String?) -> Identity.Keys {
                let headers = control.map { [IETF.RFC.`9110`.Field(name: .cacheControl, value: .init(unchecked: $0))] } ?? []
                return Identity.Keys(
                    over: .answered { _ in
                        self.reads.withLock { $0 += 1 }
                        return .init(status: self.status.withLock { $0 }, headers: .init(headers), content: [Byte](utf8: Identity.Signed.published))
                    },
                    now: { .init(secondsSinceUnixEpoch: self.seconds.withLock { $0 }) }
                )
            }
        }

        static func identity(_ keys: Identity.Keys, key: String = Identity.Signed.identifier) async throws(Identity.Failure) -> Identity {
            let token: String
            do {
                token = try Identity.Signed(
                    repository: "octo-org/octo-repo",
                    workflow: "sweep.yml",
                    audience: "a",
                    expires: .init(secondsSinceUnixEpoch: 1_900_000_000),
                    identifier: key
                ).token
            } catch {
                throw .unreadable
            }
            return try await keys.identity(of: token, audience: "a")
        }

        @Test(arguments: [("public, max-age=600", 600 as Int64), (nil, 3600)])
        func `keys are read once for their lifetime, then again`(_ control: String?, _ lifetime: Int64) async throws {
            let world = World()
            let keys = world.keys(control: control)
            for _ in 0..<3 { _ = try await Self.identity(keys) }
            world.seconds.withLock { $0 += lifetime - 1 }
            _ = try await Self.identity(keys)
            #expect(world.reads.withLock { $0 } == 1)
            world.seconds.withLock { $0 += 1 }
            _ = try await Self.identity(keys)
            #expect(world.reads.withLock { $0 } == 2)
        }

        @Test func `a key that is not held makes them be read again, at most once a minute`() async throws {
            let world = World()
            let keys = world.keys(control: nil)
            for _ in 0..<3 { await #expect(throws: Identity.Failure.unknown) { try await Self.identity(keys, key: "other") } }
            #expect(world.reads.withLock { $0 } == 1)
            world.seconds.withLock { $0 += 60 }
            await #expect(throws: Identity.Failure.unknown) { try await Self.identity(keys, key: "other") }
            #expect(world.reads.withLock { $0 } == 2)
        }

        @Test func `keys GitHub does not give are a failure, and nothing is held`() async throws {
            let world = World()
            let keys = world.keys(control: nil)
            world.status.withLock { $0 = .serviceUnavailable }
            await #expect(throws: Identity.Failure.keys(.refused(nil, .serviceUnavailable))) { try await Self.identity(keys) }
            world.status.withLock { $0 = .ok }
            #expect(try await Self.identity(keys).ref.description == "refs/heads/main")
        }
    }
#endif
