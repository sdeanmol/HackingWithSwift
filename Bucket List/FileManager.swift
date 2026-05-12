//
//  FileManager.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 10/05/26.
//


import Foundation

extension FileManager {
    func save<T: Codable>(_ data: T, to file: String) {
        let url = URL.documentsDirectory.appending(path: file)
        
        do {
            // Check if the data is a String for plain text writing
            if let stringData = data as? String {
                try stringData.write(to: url, atomically: true, encoding: .utf8)
            } else {
                // Otherwise, treat it as a Codable object for JSON
                let encoder = JSONEncoder()
                let encoded = try encoder.encode(data)
                try encoded.write(to: url, options: [.atomic, .completeFileProtection])
            }
        } catch {
            print("Could not save \(file): \(error.localizedDescription)")
        }
    }

    func load<T: Codable>(_ file: String) throws -> T {
        let url = URL.documentsDirectory.appending(path: file)

        if T.self == String.self {
            let content = try String(contentsOf: url, encoding: .utf8)
            return content as! T
        }

        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
