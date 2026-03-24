import Foundation

enum BiologicalSex: String, Codable, CaseIterable, Identifiable {
    case male
    case female
    case preferNotToSay

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .male:
            "Male"
        case .female:
            "Female"
        case .preferNotToSay:
            "Prefer Not to Say"
        }
    }
}

enum IndianRegion: String, Codable, CaseIterable, Identifiable {
    case telangana
    case andhraPradesh
    case tamilNadu

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .telangana:
            "Telangana"
        case .andhraPradesh:
            "Andhra Pradesh"
        case .tamilNadu:
            "Tamil Nadu"
        }
    }
}

enum MealType: String, Codable, CaseIterable, Identifiable {
    case breakfast
    case lunch
    case dinner
    case snack

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .breakfast:
            "Breakfast"
        case .lunch:
            "Lunch"
        case .dinner:
            "Dinner"
        case .snack:
            "Snack"
        }
    }
}

enum DietType: String, Codable, CaseIterable, Identifiable {
    case vegetarian
    case eggVegetarian
    case nonVegetarian
    case vegan

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .vegetarian:
            "Vegetarian"
        case .eggVegetarian:
            "Egg Vegetarian"
        case .nonVegetarian:
            "Non Vegetarian"
        case .vegan:
            "Vegan"
        }
    }
}

enum ActivityLevel: String, Codable, CaseIterable, Identifiable {
    case sedentary
    case lightlyActive
    case moderatelyActive
    case veryActive

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .sedentary:
            "Sedentary"
        case .lightlyActive:
            "Lightly Active"
        case .moderatelyActive:
            "Moderately Active"
        case .veryActive:
            "Very Active"
        }
    }
}

enum HealthGoal: String, Codable, CaseIterable, Identifiable {
    case loseWeight
    case maintainWeight
    case gainWeight

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .loseWeight:
            "Lose Weight"
        case .maintainWeight:
            "Maintain Weight"
        case .gainWeight:
            "Gain Weight"
        }
    }
}

enum AllergenTag: String, Codable, CaseIterable, Identifiable {
    case peanuts
    case dairy
    case gluten
    case eggs
    case soy
    case treeNuts
    case shellfish

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .peanuts:
            "Peanuts"
        case .dairy:
            "Dairy"
        case .gluten:
            "Gluten"
        case .eggs:
            "Eggs"
        case .soy:
            "Soy"
        case .treeNuts:
            "Tree Nuts"
        case .shellfish:
            "Shellfish"
        }
    }
}

enum IngredientCategory: String, Codable, CaseIterable, Identifiable {
    case vegetablesGreens
    case grainsFlours
    case lentilsLegumes
    case dairyEggs
    case meatPoultry
    case spicesMasalas
    case oilsCondiments
    case other

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .vegetablesGreens:
            "Vegetables & Greens"
        case .grainsFlours:
            "Grains & Flours"
        case .lentilsLegumes:
            "Lentils & Legumes"
        case .dairyEggs:
            "Dairy & Eggs"
        case .meatPoultry:
            "Meat & Poultry"
        case .spicesMasalas:
            "Spices & Masalas"
        case .oilsCondiments:
            "Oils & Condiments"
        case .other:
            "Other"
        }
    }
}

enum BMIStatus: CaseIterable {
    case underweight
    case normal
    case overweight
    case obese

    var label: String {
        switch self {
        case .underweight:
            "Underweight"
        case .normal:
            "Normal"
        case .overweight:
            "Overweight"
        case .obese:
            "Obese"
        }
    }

    var bmiRange: String {
        switch self {
        case .underweight:
            "< 18.5"
        case .normal:
            "18.5 - 24.9"
        case .overweight:
            "25.0 - 29.9"
        case .obese:
            "30.0+"
        }
    }
}
