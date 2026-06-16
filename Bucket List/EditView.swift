//
//  EditView.swift
//  Bucket List
//
//  Created by Anmol Rastogi on 11/05/26.
//

import SwiftUI

struct EditView: View {

    @State private var viewModel: ViewModel

    @Environment(\.dismiss) var dismiss

    private var canSave: Bool {
        !viewModel.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    init(location: Location, onSave: @escaping (Location) -> Void) {
        _viewModel = State(
            initialValue: ViewModel(location: location, onSave: onSave)
        )
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    placeHeader
                    detailsSection
                    nearbySection
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Place Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.saveLocation()
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(!canSave)
                }
            }
            .task {
                await viewModel.fetchNearbyPlaces()
            }
        }
    }

    private var placeHeader: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: "mappin.and.ellipse")
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(
                        LinearGradient(
                            colors: [.red, .orange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                    )

                VStack(alignment: .leading, spacing: 6) {
                    Text(
                        viewModel.name.isEmpty
                            ? "Untitled Place" : viewModel.name
                    )
                    .font(.title2.weight(.bold))
                    .lineLimit(2)

                    Text(
                        viewModel.description.isEmpty
                            ? "Add a short note about why this place belongs on your list."
                            : viewModel.description
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
                }
            }

            Divider()

            HStack(spacing: 12) {
                coordinateLabel(
                    title: "Latitude",
                    value: viewModel.location.latitude
                )
                coordinateLabel(
                    title: "Longitude",
                    value: viewModel.location.longitude
                )
            }
        }
        .padding(18)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
    }

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader(icon: "square.and.pencil", title: "Details")

            VStack(alignment: .leading, spacing: 8) {
                Text("Name")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                TextField("Place name", text: $viewModel.name)
                    .textInputAutocapitalization(.words)
                    .padding(12)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                    )
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Description")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                TextEditor(text: $viewModel.description)
                    .frame(minHeight: 110)
                    .padding(8)
                    .scrollContentBackground(.hidden)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                    )
            }
        }
        .sectionCardStyle()
    }

    private var nearbySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader(
                icon: "sparkle.magnifyingglass",
                title: "Nearby Places"
            )

            switch viewModel.loadingState {
            case .loaded:
                if viewModel.pages.isEmpty {
                    ContentUnavailableView(
                        "No Nearby Results",
                        systemImage: "map",
                        description: Text(
                            "Wikipedia did not return nearby places for this coordinate."
                        )
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                } else {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.pages, id: \.pageid) { page in
                            NearbyPlaceRow(page: page)
                        }
                    }
                }
            case .loading:
                loadingView
            case .failed:
                ContentUnavailableView(
                    "Could Not Load Nearby Places",
                    systemImage: "wifi.exclamationmark",
                    description: Text(
                        "Check your connection and try again later."
                    )
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
            }
        }
        .sectionCardStyle()
    }

    private var loadingView: some View {
        HStack(spacing: 12) {
            ProgressView()
            Text("Finding Wikipedia places nearby...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 18)
    }

    private func coordinateLabel(title: String, value: Double) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(value.formatted(.number.precision(.fractionLength(4))))
                .font(.callout.monospacedDigit())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func sectionHeader(icon: String, title: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(.red)
            Text(title)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

}

private struct NearbyPlaceRow: View {
    let page: Page

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            thumbnail

            VStack(alignment: .leading, spacing: 6) {
                Text(page.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text(page.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }

            Spacer(minLength: 0)
        }
        .padding(12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    @ViewBuilder
    private var thumbnail: some View {
        if let source = page.thumbnail?.source, let url = URL(string: source) {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    placeholder
                case .empty:
                    ProgressView()
                @unknown default:
                    placeholder
                }
            }
            .frame(width: 54, height: 54)
            .background(Color(.tertiarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        } else {
            placeholder
                .frame(width: 54, height: 54)
        }
    }

    private var placeholder: some View {
        Image(systemName: "building.columns")
            .font(.title3)
            .foregroundStyle(.secondary)
            .frame(width: 54, height: 54)
            .background(Color(.tertiarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct SectionCardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(18)
            .background(.background)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
            .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
    }
}

extension View {
    fileprivate func sectionCardStyle() -> some View {
        modifier(SectionCardStyle())
    }
}

#Preview {
    EditView(location: .example) { _ in }
}
