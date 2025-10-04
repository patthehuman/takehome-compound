//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//


import Foundation

public final class FirmRepository {
    public enum SortMode: Int { case byName = 0, byAUM = 1 }

    private let api: MockAPI
    public init(api: MockAPI) { self.api = api }

    public func advisorSnapshots(sort: SortMode, filter: String?) throws -> [AdvisorSnapshot] {
        let advisors = try api.fetchAdvisors()
        let accounts = try api.fetchAccounts()

        // Build lookup dictionary
        var repToAccounts: [String: [Account]] = [:]
        for account in accounts {
            if repToAccounts[account.repId] == nil {
                repToAccounts[account.repId] = []
            }
            repToAccounts[account.repId]?.append(account)
        }

        // Build snapshots
        var snaps: [AdvisorSnapshot] = []
        for advisor in advisors {
            var ownedAccounts: [Account] = []
            for custodian in advisor.custodians {
                if let accts = repToAccounts[custodian.repId] {
                    ownedAccounts.append(contentsOf: accts)
                }
            }
            
            var total: Double = 0.0
            for account in ownedAccounts {
                for holding in account.holdings {
                    total += holding.units * holding.unitPrice
                }
            }
            
            snaps.append(AdvisorSnapshot(advisor: advisor, accounts: ownedAccounts, totalMarketValue: total))
        }

        // Filter
        if let f = filter, !f.isEmpty {
            snaps = snaps.filter { $0.advisor.name.localizedCaseInsensitiveContains(f) }
        }

        // Sort
        switch sort {
        case .byName:
            snaps.sort { $0.advisor.name.localizedCompare($1.advisor.name) == .orderedAscending }
        case .byAUM:
            snaps.sort {
                if $0.totalMarketValue == $1.totalMarketValue {
                    return $0.advisor.name < $1.advisor.name
                }
                return $0.totalMarketValue > $1.totalMarketValue
            }
        }

        return snaps
    }
}
