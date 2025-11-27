//
//  ViewController.swift
//  lab3
//
//  Created by mac on 16.11.2025.
//

import Foundation
import UIKit

class UserProfile {
    var fullName: String
    var email: String
    var age: Int
    var gender: String
    var wantsNotifications: Bool

    init(
        fullName: String,
        email: String,
        age: Int,
        gender: String,
        wantsNotifications: Bool
    ) {
        self.fullName = fullName
        self.email = email
        self.age = age
        self.gender = gender
        self.wantsNotifications = wantsNotifications
    }
}

class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {

    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var notificationsSwitch: UISwitch!
    @IBOutlet weak var genderPickerView: UIPickerView!
    @IBOutlet weak var ageTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var fullNameTextField: UITextField!
    let genders = ["Чоловіча", "Жіноча", "Не визначилось"]
    var selectedGender: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        genderPickerView.dataSource = self
        genderPickerView.delegate = self
        selectedGender = genders.first
    }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(
        _ pickerView: UIPickerView,
        numberOfRowsInComponent component: Int
    ) -> Int {
        return genders.count
    }

    func pickerView(
        _ pickerView: UIPickerView,
        titleForRow row: Int,
        forComponent component: Int
    ) -> String? {
        return genders[row]
    }

    func pickerView(
        _ pickerView: UIPickerView,
        didSelectRow row: Int,
        inComponent component: Int
    ) {
        selectedGender = genders[row]
    }

    @IBAction func saveButtonTapped(_ sender: UIButton) {
        let fullName = fullNameTextField.text ?? ""
        let email = emailTextField.text ?? ""
        let ageText = ageTextField.text ?? ""
        let age = Int(ageText) ?? 0
        let gender = selectedGender ?? "Не вказано"
        let wantsNotifications = notificationsSwitch.isOn

        let profile = UserProfile(
            fullName: fullName,
            email: email,
            age: age,
            gender: gender,
            wantsNotifications: wantsNotifications
        )

        print("=== Анкета користувача ===")
        print("Ім’я та прізвище: \(profile.fullName)")
        print("Email: \(profile.email)")
        print("Вік: \(profile.age)")
        print("Стать: \(profile.gender)")
        print("Сповіщення: \(profile.wantsNotifications ? "Так" : "Ні")")
    }

}
