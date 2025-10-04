import XCTest
@testable import compound_takehome

final class AllTests: XCTestCase {
    
    private var repo: FirmRepository!
    
    override func setUp() {
        super.setUp()
        let bundle = Bundle(for: Self.self)
        let api = MockAPI(bundle: bundle)
        repo = FirmRepository(api: api)
    }
    
    override func tearDown() {
        repo = nil
        super.tearDown()
    }
    
    func testResourcesPresent() {
        let bundle = Bundle(for: Self.self)
        XCTAssertNotNil(bundle.url(forResource: "advisors", withExtension: "json"))
        XCTAssertNotNil(bundle.url(forResource: "accounts", withExtension: "json"))
        XCTAssertNotNil(bundle.url(forResource: "securities", withExtension: "json"))
    }

    func testRepIdOwnershipMapping() throws {
        let snaps = try repo.advisorSnapshots(sort: .byName, filter: nil)
        
        guard let carmen = snaps.first(where: { $0.advisor.name == "Carmen" }) else {
            XCTFail("Carmen not found")
            return
        }
        
        let repIds = Set(carmen.accounts.map { $0.repId })
        XCTAssertTrue(repIds.contains("9883"))
        XCTAssertTrue(repIds.contains("8996"))
    }

    func testAUMCalculation() throws {
        let snaps = try repo.advisorSnapshots(sort: .byName, filter: nil)
        
        guard let alice = snaps.first(where: { $0.advisor.name == "Alice" }) else {
            XCTFail("Alice not found")
            return
        }
        
        var manualAUM: Double = 0.0
        for account in alice.accounts {
            for holding in account.holdings {
                manualAUM += holding.units * holding.unitPrice
            }
        }
        
        XCTAssertEqual(alice.totalMarketValue, manualAUM, accuracy: 0.01)
    }
    
    func testSortByNameAscending() throws {
        let snaps = try repo.advisorSnapshots(sort: .byName, filter: nil)
        let names = snaps.map { $0.advisor.name }
        let sortedNames = names.sorted()
        XCTAssertEqual(names, sortedNames)
    }

    func testSortByAUMDescendingStableByName() throws {
        let snaps = try repo.advisorSnapshots(sort: .byAUM, filter: nil)
        
        for i in 1..<snaps.count {
            XCTAssertGreaterThanOrEqual(snaps[i-1].totalMarketValue, snaps[i].totalMarketValue)
        }
        
        for i in 1..<snaps.count {
            if abs(snaps[i-1].totalMarketValue - snaps[i].totalMarketValue) < 0.01 {
                XCTAssertLessThanOrEqual(snaps[i-1].advisor.name, snaps[i].advisor.name)
            }
        }
    }
}
