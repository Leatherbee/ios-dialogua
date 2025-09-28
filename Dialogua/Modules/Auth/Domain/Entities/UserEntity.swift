//
//  UserEntity.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

struct UserEntity: Identifiable, Equatable {
    let id: UUID
    let email: String
    let firstName: String
    let lastName: String
}
