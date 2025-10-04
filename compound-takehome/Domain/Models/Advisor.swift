//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//


public struct Advisor: Codable, Hashable {
    public let id: String
    public let name: String
    public let custodians: [Custodian]
}
