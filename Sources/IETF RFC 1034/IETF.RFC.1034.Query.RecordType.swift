extension IETF.RFC.`1034`.Query {
    @frozen public struct RecordType: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`1034`.Query.RecordType {
    public static let a = Self(__unchecked: (), rawValue: 1)

    public static let ns = Self(__unchecked: (), rawValue: 2)

    public static let cname = Self(__unchecked: (), rawValue: 5)

    public static let soa = Self(__unchecked: (), rawValue: 6)

    public static let ptr = Self(__unchecked: (), rawValue: 12)

    public static let mx = Self(__unchecked: (), rawValue: 15)

    public static let txt = Self(__unchecked: (), rawValue: 16)

    public static let aaaa = Self(__unchecked: (), rawValue: 28)

    public static let srv = Self(__unchecked: (), rawValue: 33)

    public static let opt = Self(__unchecked: (), rawValue: 41)
}

extension IETF.RFC.`1034`.Query.RecordType {
    public static let axfr = Self(__unchecked: (), rawValue: 252)

    public static let any = Self(__unchecked: (), rawValue: 255)
}
