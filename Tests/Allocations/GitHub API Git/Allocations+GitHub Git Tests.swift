#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_Git
    import GitHub_API_Test_Support
    import Git
    import Git_Hosting
    import Testing

    extension Allocations {
        @Test
        func `GitHub Git calls counted by hand`() {
            let commit: GitHub.Commit
            do {
                commit = try GitHub.Example.value(
                    #"{"sha":"0123456789012345678901234567890123456789","commit":{"message":"a","author":{"name":"a"},"committer":{"date":"2026-12-01T10:20:30Z"}}}"#,
                    of: GitHub.Commit.self
                )
            } catch {
                return
            }
            Self.record("Git.Commit.init(_:)", expected: 1) {
                do throws(GitHub.Failure) {
                    Benchmark.consume(try Git.Commit(commit))
                } catch {}
            }
        }
    }
#endif
