//
//  PostRepository.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//

import Foundation
import Combine
import Moya

protocol PostRepository {
    func fetchPosts() -> AnyPublisher<[Post], Error>
}

class PostRepositoryImpl: PostRepository {
    
    private let provider = MoyaProvider<PostAPI>()
    
    func fetchPosts() -> AnyPublisher<[Post], Error> {
        Future { promise in
            self.provider.request(.getPosts) { result in
                switch result {
                case .success(let response):
                    do {
                        let posts = try JSONDecoder().decode([Post].self, from: response.data)
                        promise(.success(posts))
                    } catch {
                        promise(.failure(error))
                    }
                case .failure(let error):
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}

