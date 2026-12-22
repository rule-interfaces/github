extension GitHub.Workflow.Run.Job.Log {
    public struct Failure: Hashable, Sendable {
        public let text: String
        public let excerpt: [String]

        public init?(log: String) {
            var excerpt: [String] = []
            var text: String?
            for raw in log.split(separator: "\n", omittingEmptySubsequences: true) {
                let line = Self.plain(raw)
                guard let reported = Self.reported(line) else { continue }
                if text == nil { text = reported }
                if excerpt.count < 15, !excerpt.contains(where: { $0 == line }) { excerpt.append(String(line.prefix(300))) }
            }
            guard let text else { return nil }
            self.text = text
            self.excerpt = excerpt
        }
    }
}

extension GitHub.Workflow.Run.Job.Log.Failure {
    static func reported(_ line: Substring) -> String? {
        let trimmed = line.drop { $0 == " " || $0 == "\t" }
        guard !trimmed.hasPrefix("|"), !trimmed.hasPrefix("`-") else { return nil }
        if let range = Self.range(of: " recorded an issue at ", in: line), let quote = line[..<range.lowerBound].firstIndex(of: "\"") {
            let issue = line[range.upperBound...]
            return "Test \(line[quote..<range.lowerBound]): \(Self.range(of: ": ", in: issue).map { issue[$0.upperBound...] } ?? issue)"
        }
        guard let range = Self.range(of: "error: ", in: line) else { return nil }
        guard
            Self.range(of: "Build failed", in: line) == nil,
            Self.range(of: "fatalError", in: line) == nil,
            Self.range(of: "failed with a nonzero exit code", in: line) == nil,
            Self.range(of: "Process completed with exit code", in: line) == nil
        else { return nil }
        return String(line[range.upperBound...])
    }

    private static func range(of needle: String, in line: Substring) -> Range<String.Index>? {
        let needle = needle.utf8
        let text = line.utf8
        var start = text.startIndex
        while start != text.endIndex {
            if text[start...].starts(with: needle) { return start..<text.index(start, offsetBy: needle.count) }
            text.formIndex(after: &start)
        }
        return nil
    }

    static func plain(_ raw: Substring) -> Substring {
        var line = raw.hasSuffix("\r") ? raw.dropLast() : raw
        if line.first?.isNumber == true, let space = line.firstIndex(of: " "), line[..<space].contains("T"), line[..<space].hasSuffix("Z") {
            line = line[line.index(after: space)...]
        }
        guard line.utf8.contains(0x1B) else { return line }
        var plain: Substring = ""
        var escaping = false
        for character in line {
            if escaping {
                if character.isLetter { escaping = false }
            } else if character == "\u{1B}" {
                escaping = true
            } else {
                plain.append(character)
            }
        }
        return plain
    }
}
