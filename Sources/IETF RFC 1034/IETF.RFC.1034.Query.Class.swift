extension IETF.RFC.`1034`.Query {
    @frozen public struct Class: RawRepresentable, Sendable, Hashable, Codable {
        public let rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`1034`.Query.Class {
    public static let internet = Self(__unchecked: (), rawValue: 1)

    public static let csnet = Self(__unchecked: (), rawValue: 2)

    public static let chaos = Self(__unchecked: (), rawValue: 3)

    public static let hesiod = Self(__unchecked: (), rawValue: 4)

    public static let any = Self(__unchecked: (), rawValue: 255)
}
