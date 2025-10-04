//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//

public struct Holding: Codable, Hashable {
    public let ticker: String
    public let units: Double
    public let unitPrice: Double
}
