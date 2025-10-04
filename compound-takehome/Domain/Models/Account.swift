//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//

public struct Account: Codable, Hashable {
    public let name: String
    public let number: String
    public let repId: String
    public let holdings: [Holding]
    public let custodian: String
}
