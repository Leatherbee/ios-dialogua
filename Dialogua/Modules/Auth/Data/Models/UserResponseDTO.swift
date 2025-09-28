//
//  UserResponseDTO.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

struct UserResponseDTO: Decodable {
    let id: String
    let email: String
    let firstName: String
    let lastName: String
    
    func toEntity() -> UserEntity {
        return UserEntity(
            id: UUID(uuidString: id) ?? UUID(),
            email: email,
            firstName: firstName,
            lastName: lastName
        )
    }
}
