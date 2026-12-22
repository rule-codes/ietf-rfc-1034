extension IETF.RFC.`1034`.Query {
    @frozen public struct Class: RawRepresentable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`1034`.Query.Class {
    public static let internet = Self(rawValue: 1)

    public static let csnet = Self(rawValue: 2)

    public static let chaos = Self(rawValue: 3)

    public static let hesiod = Self(rawValue: 4)

    public static let any = Self(rawValue: 255)
}
