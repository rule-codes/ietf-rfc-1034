extension IETF.RFC.`1034`.Zone {
    @frozen public struct SOA: Sendable, Hashable {
        public let primaryNameServer: IETF.RFC.`1034`.Domain

        public let responsibleMailbox: IETF.RFC.`1034`.Domain

        public let serial: UInt32

        public let refresh: UInt32

        public let retry: UInt32

        public let expire: UInt32

        public let minimum: UInt32

        public init(
            primaryNameServer: IETF.RFC.`1034`.Domain,
            responsibleMailbox: IETF.RFC.`1034`.Domain,
            serial: UInt32,
            refresh: UInt32,
            retry: UInt32,
            expire: UInt32,
            minimum: UInt32
        ) {
            self.primaryNameServer = primaryNameServer
            self.responsibleMailbox = responsibleMailbox
            self.serial = serial
            self.refresh = refresh
            self.retry = retry
            self.expire = expire
            self.minimum = minimum
        }
    }
}
