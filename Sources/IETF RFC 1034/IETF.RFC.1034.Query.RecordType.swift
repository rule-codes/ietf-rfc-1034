extension IETF.RFC.`1034`.Query {
    @frozen public struct RecordType: RawRepresentable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`1034`.Query.RecordType {
    public static let a = Self(rawValue: 1)

    public static let ns = Self(rawValue: 2)

    public static let cname = Self(rawValue: 5)

    public static let soa = Self(rawValue: 6)

    public static let ptr = Self(rawValue: 12)

    public static let mx = Self(rawValue: 15)

    public static let txt = Self(rawValue: 16)

    public static let aaaa = Self(rawValue: 28)

    public static let srv = Self(rawValue: 33)

    public static let opt = Self(rawValue: 41)
}

extension IETF.RFC.`1034`.Query.RecordType {
    public static let axfr = Self(rawValue: 252)

    public static let any = Self(rawValue: 255)
}
