#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_1034
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.1034.Zone.SOA.init makes no allocation`() throws {
            let server = try IETF.RFC.`1034`.Domain("ns1.example.com")
            let mailbox = try IETF.RFC.`1034`.Domain("hostmaster.example.com")
            Self.record(
                "IETF.RFC.`1034`.Zone.SOA.init(primaryNameServer:responsibleMailbox:serial:refresh:retry:expire:minimum:)",
                expected: 0
            ) {
                Benchmark.consume(
                    IETF.RFC.`1034`.Zone.SOA(
                        primaryNameServer: server,
                        responsibleMailbox: mailbox,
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
