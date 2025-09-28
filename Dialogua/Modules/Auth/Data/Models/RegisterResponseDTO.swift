//
//  RegisterResponseDT.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

struct RegisterResponseDTO: Decodable {
    let accessToken: String?
    let user: UserResponseDTO
}
