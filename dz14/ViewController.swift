//
//  ViewController.swift
//  dz14
//
//  Created by Akhmed Mongush on 14/02/2026.
//
import UIKit

class ViewController: UIViewController {
    
    private var photos: [PhotoCellModel] = [
        PhotoCellModel(image: "bear", imageName: "Hungry bear", date: "May 5"),
        PhotoCellModel(image: "tupik", imageName: "What you're looking at?", date: "June 15"),
        PhotoCellModel(image: "tiger", imageName: "Spying", date: "September 12"),
        PhotoCellModel(image: "sunset", imageName: "Beautiful sunset", date: "July 7"),
        PhotoCellModel(image: "snake", imageName: "Pssssst", date: "December 2"),
        PhotoCellModel(image: "owl", imageName: "Hallo?", date: "March 2"),
        PhotoCellModel(image: "outter", imageName: "My friends", date: "April 23"),
        PhotoCellModel(image: "monkey", imageName: "Exercising", date: "October 1"),
        PhotoCellModel(image: "ladybug", imageName: "Loves me...", date: "August 14"),
        PhotoCellModel(image: "horns", imageName: "The horns!", date: "May 23"),
        PhotoCellModel(image: "giraffe", imageName: "In the savana", date: "June 30"),
        PhotoCellModel(image: "frog", imageName: "Just chilling", date: "September 11"),
        PhotoCellModel(image: "fish", imageName: "Underwater", date: "May 13"),
        PhotoCellModel(image: "elephant", imageName: "Sunset #23", date: "June 23"),
        PhotoCellModel(image: "deer", imageName: "Near Erebor", date: "February 12"),
        PhotoCellModel(image: "birds", imageName: "Let's dance!", date: "July 22"),
        PhotoCellModel(image: "bear1", imageName: "hey buddy!", date: "June 25"),
    ]
    
    private var savedPhotos: [PhotoCellModel] = []
    private var showingSavedPhotos = false {
        didSet {
            updateFloatingButtonVisibility()
            collectionView.collectionViewLayout.invalidateLayout()
            collectionView.reloadData()
        }
    }
    
    private let layout: UICollectionViewFlowLayout = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        return layout
    }()
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        return collectionView
    }()
    
    private let segmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Images", "Saved"])
        control.selectedSegmentIndex = 0
        control.translatesAutoresizingMaskIntoConstraints = false
        control.backgroundColor = .systemBackground
        control.selectedSegmentTintColor = .systemMint
        control.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        control.setTitleTextAttributes([.foregroundColor: UIColor.black], for: .normal)
        control.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
        return control
    }()
    
    private let headerContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBackground
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Wildlife photography"
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let floatingButton: UIButton = {
        let button = UIButton()
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 30, weight: .medium)
        button.backgroundColor = .systemMint
        button.tintColor = .white
        button.layer.cornerRadius = 30
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.3
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 5
        button.translatesAutoresizingMaskIntoConstraints = false
        button.alpha = 1
        button.addTarget(self, action: #selector(floatingButtonTapped), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
    }
    
    
    private func setupSubviews() {
        headerContainer.addSubview(titleLabel)
        headerContainer.addSubview(segmentedControl)
        view.addSubview(headerContainer)
        
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.register(PhotoCell.self, forCellWithReuseIdentifier: PhotoCell.identifier)
        collectionView.backgroundColor = .systemBackground
        view.addSubview(collectionView)
        
        view.addSubview(floatingButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            headerContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            titleLabel.topAnchor.constraint(equalTo: headerContainer.topAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: headerContainer.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: headerContainer.trailingAnchor, constant: -16),
            
            segmentedControl.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            segmentedControl.leadingAnchor.constraint(equalTo: headerContainer.leadingAnchor, constant: 16),
            segmentedControl.trailingAnchor.constraint(equalTo: headerContainer.trailingAnchor, constant: -16),
            segmentedControl.bottomAnchor.constraint(equalTo: headerContainer.bottomAnchor, constant: -8),
            segmentedControl.heightAnchor.constraint(equalToConstant: 32),
            
            collectionView.topAnchor.constraint(equalTo: headerContainer.bottomAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            floatingButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            floatingButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            floatingButton.widthAnchor.constraint(equalToConstant: 60),
            floatingButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    
    private func updateFloatingButtonVisibility() {
        UIView.animate(withDuration: 0.3) {
            self.floatingButton.alpha = self.showingSavedPhotos ? 0 : 1
            self.floatingButton.isEnabled = !self.showingSavedPhotos
        }
    }
    
    @objc private func segmentChanged() {
        showingSavedPhotos = segmentedControl.selectedSegmentIndex == 1
    }
    
    @objc private func floatingButtonTapped() {
        let randomIndex = Int.random(in: 0..<photos.count)
        let randomPhoto = photos[randomIndex]
        
        let copiedPhoto = PhotoCellModel(
            image: randomPhoto.image,
            imageName: "\(randomPhoto.imageName)",
            date: randomPhoto.date
        )
        
        photos.append(copiedPhoto)
        
        if !showingSavedPhotos {
            collectionView.reloadData()
        }
    }
}

extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return showingSavedPhotos ? savedPhotos.count : photos.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PhotoCell.identifier, for: indexPath) as? PhotoCell else {
            return UICollectionViewCell()
        }
        
        let model = showingSavedPhotos ? savedPhotos[indexPath.row] : photos[indexPath.row]
        cell.configure(with: model)
        cell.delegate = self
        cell.indexPath = indexPath
        
        return cell
    }
}

extension ViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 8
        let leftRightInsets: CGFloat = 32
        let numberOfColumns: CGFloat = showingSavedPhotos ? 2 : 3
        let totalSpacing = (numberOfColumns - 1) * spacing
        let availableWidth = collectionView.bounds.width - leftRightInsets - totalSpacing
        let width = floor(availableWidth / numberOfColumns)
        
        if showingSavedPhotos {
            return CGSize(width: width, height: width * 1.3)
        } else {
            return CGSize(width: width, height: width * 1.2)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }
}

extension ViewController: PhotoCellDelegate {
    func didTapImage(in cell: PhotoCell, with image: UIImage?, frame: CGRect, indexPath: IndexPath) {
        guard let image = image else { return }
        
        let fullScreenVC = FullScreenImageViewController()
        fullScreenVC.image = image
        fullScreenVC.photoModel = showingSavedPhotos ? savedPhotos[indexPath.row] : photos[indexPath.row]
        fullScreenVC.delegate = self
        fullScreenVC.indexPath = indexPath
        fullScreenVC.isFromSavedSection = showingSavedPhotos
        
        navigationController?.pushViewController(fullScreenVC, animated: true)
    }
}

extension ViewController: FullScreenImageViewControllerDelegate {
    func didSavePhoto(_ photo: PhotoCellModel, at indexPath: IndexPath) {
        if !savedPhotos.contains(where: { $0.imageName == photo.imageName }) {
            savedPhotos.append(photo)
            
            if showingSavedPhotos {
                collectionView.reloadData()
            }
        }
    }
    
    func didRemovePhoto(_ photo: PhotoCellModel, at indexPath: IndexPath) {
        if let index = savedPhotos.firstIndex(where: { $0.imageName == photo.imageName }) {
            savedPhotos.remove(at: index)
            
            if showingSavedPhotos {
                collectionView.reloadData()
            }
        }
    }
}
