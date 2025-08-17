//
//  PostViewDetail.swift
//  TestSigmaTech
//
//  Created by Stefan Jivalino on 17/08/25.
//

import UIKit
import SnapKit

class PostDetailView: UIViewController {
    
    private let post: Post
    
    // MARK: - UI
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.numberOfLines = 0
        return label
    }()
    
    private let bodyLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.numberOfLines = 0
        label.textColor = .gray
        return label
    }()
    
    // MARK: - Init
    init(post: Post) {
        self.post = post
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        // title = "Detail"  ← dihapus
        
        setupViews()
        bindData()
    }
    
    private func setupViews() {
        view.addSubview(titleLabel)
        view.addSubview(bodyLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        
        bodyLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(20)
        }
    }
    
    private func bindData() {
        titleLabel.text = post.title
        bodyLabel.text = post.body
    }
}


