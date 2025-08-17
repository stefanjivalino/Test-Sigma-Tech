//
//  PostAPI.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//

import Moya

enum PostAPI {
    case getPosts
}

extension PostAPI: TargetType {
    var baseURL: URL { URL(string: "https://jsonplaceholder.typicode.com")! }
    
    var path: String {
        switch self {
        case .getPosts:
            return "/posts"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .getPosts: return .get
        }
    }
    
    var task: Task {
        switch self {
        case .getPosts: return .requestPlain
        }
    }
    
    var headers: [String : String]? {
        return ["Content-Type": "application/json"]
    }
    
    var sampleData: Data { Data() }
}


