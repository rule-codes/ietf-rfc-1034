extension IETF.RFC.`1034`.Resource {
    @frozen public struct TTL: RawRepresentable, Sendable, Hashable, Codable, Comparable {
        public let rawValue: UInt32

        public init(rawValue: UInt32) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt32) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`1034`.Resource.TTL {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`1034`.Resource.TTL {
    public static let zero = Self(__unchecked: (), rawValue: 0)

    public static let oneMinute = Self(__unchecked: (), rawValue: 60)

    public static let fiveMinutes = Self(__unchecked: (), rawValue: 300)

    public static let oneHour = Self(__unchecked: (), rawValue: 3600)

    public static let oneDay = Self(__unchecked: (), rawValue: 86400)

    public static let oneWeek = Self(__unchecked: (), rawValue: 604800)
}
