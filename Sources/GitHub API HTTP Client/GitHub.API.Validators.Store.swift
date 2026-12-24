#if HTTPClient
    import Byte
    import GitHub
    import HTTP
    import IETF_RFC_9110

    extension GitHub.API.Validators {
        struct Store: Swift.Sendable {
            var kept: [Key: Kept] = [:]
            var bytes = 0
            var clock: Swift.UInt64 = 0
        }
    }

    extension GitHub.API.Validators.Store {
        mutating func answer(for key: GitHub.API.Validators.Key) -> GitHub.API.Validators.Kept? {
            guard kept[key] != nil else { return nil }
            clock += 1
            kept[key]?.used = clock
            return kept[key]
        }

        mutating func keep(
            tag: IETF.RFC.`9110`.Field.Value,
            answer: IETF.RFC.`9110`.Message.Response<[Byte]>,
            for key: GitHub.API.Validators.Key,
            limit: Swift.Int,
            bound: Swift.Int
        ) {
            let size = answer.headers.reduce(answer.content?.count ?? 0) { $0 + $1.value.text.utf8.count }
            if let before = kept.removeValue(forKey: key) { bytes -= before.size }
            guard limit > 0, size <= bound / 8 else { return }
            clock += 1
            kept[key] = GitHub.API.Validators.Kept(tag: tag, answer: answer, size: size, used: clock)
            bytes += size
            if kept.count > limit || bytes > bound { evict(to: limit - limit / 8, and: bound - bound / 8) }
        }

        mutating func evict(to limit: Swift.Int, and bound: Swift.Int) {
            for (key, entry) in kept.sorted(by: { $0.value.used < $1.value.used }) {
                guard kept.count > limit || bytes > bound else { return }
                kept[key] = nil
                bytes -= entry.size
            }
        }
    }
#endif
