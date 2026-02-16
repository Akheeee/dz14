//
//  PhotoCell.swift
//  dz14
//
//  Created by Akhmed Mongush on 15/02/2026.
//
import UIKit

protocol PhotoCellDelegate: AnyObject {
    func didTapImage(in cell: PhotoCell, with image: UIImage?, frame: CGRect, indexPath: IndexPath)
}

class PhotoCell: UICollectionViewCell {
    
    static let identifier: String = "PhotoCell"
    weak var delegate: PhotoCellDelegate?
    var indexPath: IndexPath?

    private let imageView = UIImageView()
    private let imageName = UILabel()
    private let dateLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        setupTapGesture()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
        imageName.text = nil
        dateLabel.text = nil
        indexPath = nil
    }
    
    private func setupTapGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        imageView.isUserInteractionEnabled = true
        imageView.addGestureRecognizer(tap)
    }
    
    @objc private func imageTapped() {
        guard let indexPath = indexPath else { return }
        delegate?.didTapImage(in: self, with: imageView.image, frame: imageView.frame, indexPath: indexPath)
    }

    private func setupViewProperties() {
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 0.1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowRadius = 4
    }

    private func setupSubviews() {
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.backgroundColor = .systemGroupedBackground

        imageName.translatesAutoresizingMaskIntoConstraints = false
        imageName.textAlignment = .left
        imageName.numberOfLines = 2
        imageName.font = .systemFont(ofSize: 10, weight: .regular)
        
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.numberOfLines = 1
        dateLabel.font = .systemFont(ofSize: 10)
        dateLabel.textColor = .secondaryLabel

        contentView.addSubview(imageView)
        contentView.addSubview(imageName)
        contentView.addSubview(dateLabel)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            imageView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.7),
            
            imageName.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 4),
            imageName.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            imageName.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            imageName.heightAnchor.constraint(equalToConstant: 14),
            
            dateLabel.topAnchor.constraint(equalTo: imageName.bottomAnchor, constant: 2),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            dateLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            dateLabel.heightAnchor.constraint(equalToConstant: 10)
        ])
    }

    func configure(with model: PhotoCellModel) {
        imageView.image = UIImage(named: model.image)
        imageName.text = model.imageName
        dateLabel.text = model.date
    }
}
