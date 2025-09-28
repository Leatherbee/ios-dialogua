//
//  LoginResponseDTO.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

struct LoginResponseDTO: Decodable {
    let accessToken: String?
    let user: UserResponseDTO
}
