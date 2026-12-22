#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub
    import GitHub_Git
    import Git_Hosting
    import IETF_RFC_3339
    import Testing

    extension Allocations {
        @Test
        func `GitHub Git calls counted by hand`() {
            let committed: IETF.RFC.`3339`.DateTime
            do {
                committed = try IETF.RFC.`3339`.DateTime("2026-12-01T10:20:30Z")
            } catch {
                return
            }
            let commit = GitHub.Commit(
                sha: "0123456789012345678901234567890123456789",
                node: "a",
                parents: [],
                message: "a",
                author: "a",
                committed: committed
            )
            Self.record("Git.Commit.init(_:)", expected: 1) {
                do throws(Git.Hosting.Failure) {
                    Benchmark.consume(try Git.Commit(commit))
                } catch {}
            }
        }
    }
#endif
