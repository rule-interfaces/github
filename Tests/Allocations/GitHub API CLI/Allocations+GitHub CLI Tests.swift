#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_CLI
    import Testing

    extension Allocations {
        @Test
        func `GitHub CLI calls counted by hand`() {
            Self.record("GitHub.CLI.api", expected: 100) { Benchmark.consume(GitHub.CLI().api) }
            let bytes = Array("HTTP/2.0 200 OK\nContent-Type: application/json\n\n{}".utf8)
            Self.record("GitHub.CLI.response(_:)", expected: 3) {
                do throws(GitHub.CLI.Error) {
                    Benchmark.consume(try GitHub.CLI.response(bytes))
                } catch {}
            }
        }
    }
#endif
