#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_CLI
    import Testing

    extension Allocations {
        @Test
        func `GitHub CLI calls counted by hand`() {
            Self.record("GitHub.API.CLI.api", expected: 100) { Benchmark.consume(GitHub.API.CLI().api) }
            let bytes = Array("HTTP/2.0 200 OK\nContent-Type: application/json\n\n{}".utf8)
            Self.record("GitHub.API.CLI.response(_:)", expected: 3) {
                do throws(GitHub.API.CLI.Error) {
                    Benchmark.consume(try GitHub.API.CLI.response(bytes))
                } catch {}
            }
        }
    }
#endif
