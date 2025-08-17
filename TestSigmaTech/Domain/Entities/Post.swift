//
//  Post.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//

struct Post: Identifiable, Decodable {
    let id: Int
    let title: String
    let body: String
}
