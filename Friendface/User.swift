import Foundation
import SwiftData

@Model
class User: Codable, Identifiable, Hashable {
    var id: String
    var isActive: Bool
    var name: String
    var age: Int
    var company: String
    var email: String
    var address: String
    var about: String
    var registered: Date
    var tags: [String]
    var friends: [Friend]

    enum CodingKeys: String, CodingKey {
        case id
        case isActive
        case name
        case age
        case company
        case email
        case address
        case about
        case registered
        case tags
        case friends
    }

    init(
        id: String = "",
        isActive: Bool = false,
        name: String = "",
        age: Int = 0,
        company: String = "",
        email: String = "",
        address: String = "",
        about: String = "",
        registered: Date = .distantPast,
        tags: [String] = [],
        friends: [Friend] = []
    ) {
        self.id = id
        self.isActive = isActive
        self.name = name
        self.age = age
        self.company = company
        self.email = email
        self.address = address
        self.about = about
        self.registered = registered
        self.tags = tags
        self.friends = friends
    }

    required convenience init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.init(
            id: try container.decodeIfPresent(String.self, forKey: .id) ?? "",
            isActive: try container.decodeIfPresent(
                Bool.self,
                forKey: .isActive
            ) ?? false,
            name: try container.decodeIfPresent(String.self, forKey: .name)
                ?? "",
            age: try container.decodeIfPresent(Int.self, forKey: .age) ?? 0,
            company: try container.decodeIfPresent(
                String.self,
                forKey: .company
            ) ?? "",
            email: try container.decodeIfPresent(String.self, forKey: .email)
                ?? "",
            address: try container.decodeIfPresent(
                String.self,
                forKey: .address
            ) ?? "",
            about: try container.decodeIfPresent(String.self, forKey: .about)
                ?? "",
            registered: try container.decodeIfPresent(
                Date.self,
                forKey: .registered
            ) ?? .distantPast,
            tags: try container.decodeIfPresent([String].self, forKey: .tags)
                ?? [],
            friends: try container.decodeIfPresent(
                [Friend].self,
                forKey: .friends
            ) ?? []
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(isActive, forKey: .isActive)
        try container.encode(name, forKey: .name)
        try container.encode(age, forKey: .age)
        try container.encode(company, forKey: .company)
        try container.encode(email, forKey: .email)
        try container.encode(address, forKey: .address)
        try container.encode(about, forKey: .about)
        try container.encode(registered, forKey: .registered)
        try container.encode(tags, forKey: .tags)
        try container.encode(friends, forKey: .friends)
    }
}
