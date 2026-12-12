#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_1034
    import Testing

    extension Allocations {
        nonisolated(unsafe) static let server: IETF.RFC.`1034`.Domain = try! IETF.RFC.`1034`.Domain("ns1.example.com")

        nonisolated(unsafe) static let mailbox: IETF.RFC.`1034`.Domain = try! IETF.RFC.`1034`.Domain("hostmaster.example.com")

        @Test
        func `IETF.RFC.1034.Zone.SOA.init makes no allocation`() {
            Self.record(
                "IETF.RFC.`1034`.Zone.SOA.init(primaryNameServer:responsibleMailbox:serial:refresh:retry:expire:minimum:)",
                expected: 0
            ) {
                Benchmark.consume(
                    IETF.RFC.`1034`.Zone.SOA(
                        primaryNameServer: Self.server,
                        responsibleMailbox: Self.mailbox,
                        serial: 2_026_121_201,
                        refresh: 7_200,
                        retry: 3_600,
                        expire: 1_209_600,
                        minimum: 3_600
                    )
                )
            }
        }
    }
#endif
