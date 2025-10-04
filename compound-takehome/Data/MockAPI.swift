//
//  AdvisorSnapshot.swift
//  compound-takehome
//
//  Created by Patrick Meyer on 10/3/25.
//


import Foundation

public final class MockAPI {
    private let bundle: Bundle
    public init(bundle: Bundle) { self.bundle = bundle }

    public func fetchAdvisors() throws -> [Advisor] {
        try load([Advisor].self, file: "advisors")
    }
    
    public func fetchAccounts() throws -> [Account] {
        try load([Account].self, file: "accounts")
    }
    
    public func fetchSecurities() throws -> [Security] {
        try load([Security].self, file: "securities")
    }

    private func load<T: Decodable>(_ type: T.Type, file: String) throws -> T {
        guard let url = bundle.url(forResource: file, withExtension: "json") else {
            throw NSError(domain: "MockAPI", code: 1, userInfo: [NSLocalizedDescriptionKey: "Missing resource: \(file).json"])
        }
        
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
