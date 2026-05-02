import Foundation
struct User : Codable, Identifiable, Hashable {
	let id : String
	let isActive : Bool
    let name : String
	let age : Int
	let company : String
	let email : String
	let address : String
	let about : String
	let registered : Date
	let tags : [String]
	let friends : [Friend]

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

	init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)

		self.init(
			id: try container.decodeIfPresent(String.self, forKey: .id) ?? "",
			isActive: try container.decodeIfPresent(Bool.self, forKey: .isActive) ?? false,
			name: try container.decodeIfPresent(String.self, forKey: .name) ?? "",
			age: try container.decodeIfPresent(Int.self, forKey: .age) ?? 0,
			company: try container.decodeIfPresent(String.self, forKey: .company) ?? "",
			email: try container.decodeIfPresent(String.self, forKey: .email) ?? "",
			address: try container.decodeIfPresent(String.self, forKey: .address) ?? "",
			about: try container.decodeIfPresent(String.self, forKey: .about) ?? "",
			registered: try container.decodeIfPresent(Date.self, forKey: .registered) ?? .distantPast,
			tags: try container.decodeIfPresent([String].self, forKey: .tags) ?? [],
			friends: try container.decodeIfPresent([Friend].self, forKey: .friends) ?? []
		)
	}
}
