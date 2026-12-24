#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `GitHub HTTP clients counted by hand`() {
            let http = HTTP.Client.answered { _ in .init(status: .ok, content: nil) }
            let validators = GitHub.API.Validators()
            Self.record("GitHub.API.Validators.revalidating(_:)", expected: 2) { Benchmark.consume(validators.revalidating(http)) }
            Self.record("GitHub.client(token:agent:version:over:)", expected: 23) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try GitHub.client(token: "a", agent: "a", version: "2022-11-28", over: http))
                } catch {}
            }
        }
    }
#endif
