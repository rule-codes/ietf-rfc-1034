extension IETF.RFC.`1034`.Resource {
    @frozen public struct TTL: RawRepresentable, Hashable, Codable, Comparable {
        public let rawValue: UInt32

        public init(rawValue: UInt32) {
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
    public static let zero = Self(rawValue: 0)

    public static let oneMinute = Self(rawValue: 60)

    public static let fiveMinutes = Self(rawValue: 300)

    public static let oneHour = Self(rawValue: 3600)

    public static let oneDay = Self(rawValue: 86400)

    public static let oneWeek = Self(rawValue: 604800)
}
