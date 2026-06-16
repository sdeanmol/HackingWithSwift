import SwiftUI

struct ContentView: View {
    // 1. Define our conversion categories
    enum ConversionType: String, CaseIterable, Identifiable {
        case length = "Length"
        case temp = "Temperature"
        case time = "Time"
        case volume = "Volume"
        var id: Self { self }
    }
    
    // 2. State for the UI
    @State private var selectedCategory: ConversionType = .length
    @State private var inputValue = 0.0
    @State private var inputUnit = "Meters"
    @State private var outputUnit = "Kilometers"
    @FocusState private var inputIsFocused: Bool
    
    // 3. Units data based on selection
    var units: [String] {
        switch selectedCategory {
        case .length: return ["Meters", "Kilometers", "Feet", "Yards", "Miles"]
        case .temp:   return ["Celsius", "Fahrenheit", "Kelvin"]
        case .time:   return ["Seconds", "Minutes", "Hours", "Days"]
        case .volume: return ["Milliliters", "Liters", "Cups", "Pints", "Gallons"]
        }
    }
    
    // 4. The Math Logic
    var result: Double {
        // We convert everything to a "Base Unit" first
        var baseValue: Double = 0
        
        // Step A: Input to Base
        switch inputUnit {
            // Length Base: Meters
        case "Kilometers": baseValue = inputValue * 1000
        case "Feet":       baseValue = inputValue * 0.3048
        case "Yards":      baseValue = inputValue * 0.9144
        case "Miles":      baseValue = inputValue * 1609.34
            // Temp Base: Celsius
        case "Fahrenheit": baseValue = (inputValue - 32) * 5/9
        case "Kelvin":     baseValue = inputValue - 273.15
            // Time Base: Seconds
        case "Minutes":    baseValue = inputValue * 60
        case "Hours":      baseValue = inputValue * 3600
        case "Days":       baseValue = inputValue * 86400
            // Volume Base: Milliliters
        case "Liters":     baseValue = inputValue * 1000
        case "Cups":       baseValue = inputValue * 240
        case "Pints":      baseValue = inputValue * 473.176
        case "Gallons":    baseValue = inputValue * 3785.41
        default:           baseValue = inputValue
        }
        
        // Step B: Base to Output
        switch outputUnit {
        case "Kilometers": return baseValue / 1000
        case "Feet":       return baseValue / 0.3048
        case "Yards":      return baseValue / 0.9144
        case "Miles":      return baseValue / 1609.34
        case "Fahrenheit": return (baseValue * 9/5) + 32
        case "Kelvin":     return baseValue + 273.15
        case "Minutes":    return baseValue / 60
        case "Hours":      return baseValue / 3600
        case "Days":       return baseValue / 86400
        case "Liters":     return baseValue / 1000
        case "Cups":       return baseValue / 240
        case "Pints":      return baseValue / 473.176
        case "Gallons":    return baseValue / 3785.41
        default:           return baseValue
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Select Category") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(ConversionType.allCases) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }.pickerStyle(.segmented)
                    .onChange(of: selectedCategory) {
                        // Reset units when category changes to avoid index errors
                        inputUnit = units[0]
                        outputUnit = units[1]
                    }
                }
                
                Section("Input Value") {
                    TextField("Amount", value: $inputValue, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($inputIsFocused)
                    
                    Picker("From", selection: $inputUnit) {
                        ForEach(units, id: \.self) { Text($0) }
                    }
                }
                
                Section("Output Value") {
                    Picker("To", selection: $outputUnit) {
                        ForEach(units, id: \.self) { Text($0) }
                    }
                    Text(result.formatted())
                        .font(.headline)
                        .foregroundColor(.blue)
                }
            }
            .navigationTitle("Converter Plus")
            .toolbar {
                if inputIsFocused {
                    Button("Done") { inputIsFocused = false }
                }
            }
        }
    }
}

#Preview {
    
    ContentView()
    
}
