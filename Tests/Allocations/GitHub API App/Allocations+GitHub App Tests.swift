#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import GitHub_API_App
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `GitHub App calls counted by hand`() {
            Self.record("GitHub.API.Installation.Permission.init(argument:)", expected: 0) {
                do throws(GitHub.API.App.Error) {
                    Benchmark.consume(try GitHub.API.Installation.Permission(argument: "contents=read"))
                } catch {}
            }
            Self.record("GitHub.API.App.Token.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.App.Token.Coder().shape) }
            let token = GitHub.API.App.Token(value: "a", expires: 1)
            Self.record("GitHub.API.App.Token.Coder.serialize(_:into:)", expected: 1) {
                var bytes: [UInt8] = []
                bytes.reserveCapacity(1024)
                do throws(JSON.Error) {
                    try GitHub.API.App.Token.coder.serialize(token, into: &bytes)
                } catch {}
                Benchmark.consume(bytes)
            }
        }
    }
#endif
