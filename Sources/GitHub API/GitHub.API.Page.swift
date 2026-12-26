extension GitHub.API {
    @frozen public struct Page: Hashable, Sendable {
        public let number: Int64
        public let size: Size

        public init(number: Int64 = 1, size: Size = .maximum) {
            self.number = number
            self.size = size
        }
    }
}
