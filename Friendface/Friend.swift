import Foundation
import SwiftData

//@Model
struct Friend : Codable, Identifiable, Hashable {
	let id : String
	let name : String

	enum CodingKeys: String, CodingKey {
		case id
		case name
	}

	init(id: String = "", name: String = "") {
		self.id = id
		self.name = name
	}

	init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)

		self.init(
			id: try container.decodeIfPresent(String.self, forKey: .id) ?? "",
			name: try container.decodeIfPresent(String.self, forKey: .name) ?? ""
		)
	}
}
