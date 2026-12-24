import Product_Macro

extension IETF.RFC.`1034`.Zone {
    @Memberwise
    @frozen public struct SOA: Hashable {
        public let primaryNameServer: IETF.RFC.`1034`.Domain

        public let responsibleMailbox: IETF.RFC.`1034`.Domain

        public let serial: UInt32

        public let refresh: UInt32

        public let retry: UInt32

        public let expire: UInt32

        public let minimum: UInt32
    }
}
