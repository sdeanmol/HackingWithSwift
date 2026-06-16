import Foundation
import SwiftData

@Model
class Friend : Codable, Identifiable, Hashable {
	var id : String
	var name : String

	enum CodingKeys: String, CodingKey {
		case id
		case name
	}

	init(id: String = "", name: String = "") {
		self.id = id
		self.name = name
	}

	required convenience init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)

		self.init(
			id: try container.decodeIfPresent(String.self, forKey: .id) ?? "",
			name: try container.decodeIfPresent(String.self, forKey: .name) ?? ""
		)
	}
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
    }
}
