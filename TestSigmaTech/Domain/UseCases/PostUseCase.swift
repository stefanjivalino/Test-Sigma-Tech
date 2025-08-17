//
//  PostUseCase.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//
import Combine

class GetPostsUseCase {
    private let repository: PostRepository
    
    init(repository: PostRepository) {
        self.repository = repository
    }
    
    func execute() -> AnyPublisher<[Post], Error> {
        repository.fetchPosts()
    }
}


