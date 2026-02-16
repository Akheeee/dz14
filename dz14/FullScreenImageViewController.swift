//
//  FullScreenImageViewController.swift
//  dz14
//
//  Created by Akhmed Mongush on 15/02/2026.
//
import UIKit

protocol FullScreenImageViewControllerDelegate: AnyObject {
    func didSavePhoto(_ photo: PhotoCellModel, at indexPath: IndexPath)
    func didRemovePhoto(_ photo: PhotoCellModel, at indexPath: IndexPath)
}

class FullScreenImageViewController: UIViewController {
    
    var image: UIImage?
    var photoModel: PhotoCellModel?
    var indexPath: IndexPath?
    var isFromSavedSection = false
    weak var delegate: FullScreenImageViewControllerDelegate?
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .black
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let actionButton: UIButton = {
        let button = UIButton()
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(actionButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private var isSaved = false {
        didSet {
            updateButtonAppearance()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupConstraints()
        configureView()
    }
    
    private func setupView() {
        view.backgroundColor = .white
        view.addSubview(imageView)
        view.addSubview(actionButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            actionButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            actionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            actionButton.widthAnchor.constraint(equalToConstant: 70),
            actionButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    private func configureView() {
        imageView.image = image
        isSaved = isFromSavedSection
    }
    
    private func updateButtonAppearance() {
        if isSaved {
            actionButton.backgroundColor = .systemRed
            actionButton.setTitle("Remove", for: .normal)
        } else {
            actionButton.backgroundColor = .systemMint
            actionButton.setTitle("Save", for: .normal)
        }
        
        UIView.animate(withDuration: 0.2, animations: {
            self.actionButton.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                self.actionButton.transform = .identity
            }
        }
    }
    
    @objc private func actionButtonTapped() {
        guard let photoModel = photoModel, let indexPath = indexPath else { return }
        
        if isSaved {
            delegate?.didRemovePhoto(photoModel, at: indexPath)
        } else {
            let savedPhoto = PhotoCellModel(
                image: photoModel.image,
                imageName: photoModel.imageName,
                date: photoModel.date
            )
            
            delegate?.didSavePhoto(savedPhoto, at: indexPath)
        }
        
        isSaved.toggle()
    }
}
