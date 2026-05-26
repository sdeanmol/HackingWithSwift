//
//  User.swift
//  WhoAreYou
//
//  Created by Anmol Rastogi on 21/05/26.
//

import Foundation
import SwiftData

@Model
final class User {
    var firstname: String
    var lastname: String
    @Attribute(.externalStorage) var photo: Data

    init(firstname: String, lastname: String, photo: Data) {
        self.firstname = firstname
        self.lastname = lastname
        self.photo = photo
    }
}
