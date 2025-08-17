//
//  PostViewModel.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//

import Combine
import Foundation

class PostListViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let getPostsUseCase: GetPostsUseCase
    private var cancellables = Set<AnyCancellable>()
    
    init(getPostsUseCase: GetPostsUseCase) {
        self.getPostsUseCase = getPostsUseCase
    }
    
    func fetchPosts() {
        isLoading = true
        errorMessage = nil
        
        getPostsUseCase.execute()
            .receive(on: DispatchQueue.main)
            .handleEvents(receiveCompletion: { [weak self] _ in
                self?.isLoading = false
            })
            .sink { [weak self] completion in
                if case let .failure(error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] posts in
                self?.posts = posts
            }
            .store(in: &cancellables)
    }
}

