//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//

public struct AdvisorSnapshot: Hashable {
    public let advisor: Advisor
    public let accounts: [Account]
    public let totalMarketValue: Double
}
