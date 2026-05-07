//
//  PaywallView.swift
//  NGNTech
//

import SwiftUI

struct PaywallView: View {

    @ObservedObject var viewModel: PaywallViewModel

    var body: some View {
        GeometryReader { proxy in
            let width        = proxy.size.width
            let heroHeight   = width * AppMetrics.heroHeightRatio
            let heroOverlap  = width * AppMetrics.heroOverlapRatio
            let gradientH    = width * AppMetrics.heroGradientRatio

            ZStack(alignment: .top) {
                AppColor.background
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            PaywallHeroView(
                                height: heroHeight,
                                gradientHeight: gradientH
                            )

                            VStack(spacing: 20) {
                                PaywallTitleView()
                                PaywallAdvantagesView()
                            }
                            .padding(.horizontal, AppMetrics.textBlockHorizontal)
                            .padding(.top, -heroOverlap)
                            .padding(.bottom, 12)
                        }
                    }
                    .frame(maxHeight: .infinity)

                    bottomBlock
                        .padding(.horizontal, AppMetrics.contentHorizontal)
                        .padding(.top, 8)
                        .padding(.bottom, 8)
                }
            }
            .overlay(alignment: .topTrailing) {
                PaywallCloseButton(action: viewModel.tapClose)
                    .padding(.top, AppMetrics.closeButtonInsetTop)
                    .padding(.trailing, AppMetrics.closeButtonInsetTrailing)
            }
            .disabled(viewModel.isInteractionDisabled)
            .alert(item: alertBinding, content: makeAlert)
            .sheet(item: $viewModel.legalLink) { link in
                WebViewSheet(link: link)
            }
            .animation(.easeInOut(duration: 0.2), value: viewModel.status)
            .animation(.easeInOut(duration: 0.2), value: viewModel.selectedPlan)
            .animation(.easeInOut(duration: 0.25), value: viewModel.variant)
        }
    }

    // MARK: - Bottom

    private var bottomBlock: some View {
        VStack(spacing: 12) {
            PaywallPlansSection(
                selectedPlan: viewModel.selectedPlan,
                onSelect: viewModel.selectPlan
            )

            VStack(spacing: 6) {
                PaywallCTAButton(
                    title: viewModel.ctaTitle,
                    isLoading: viewModel.isPurchasing,
                    action: { Task { await viewModel.tapCTA() } }
                )
                PaywallConditionsView()
            }

            PaywallTermsBar(
                isRestoring: viewModel.isRestoring,
                onRestore: { Task { await viewModel.tapRestore() } },
                onLegal: viewModel.tapLegalLink
            )
        }
    }

    // MARK: - Alert

    private var alertBinding: Binding<PaywallViewModel.Alert?> {
        Binding(
            get: { viewModel.alert },
            set: { viewModel.alert = $0 }
        )
    }

    private func makeAlert(_ alert: PaywallViewModel.Alert) -> Alert {
        if let message = alert.message {
            return Alert(
                title: Text(alert.title),
                message: Text(message),
                dismissButton: .default(Text("OK"))
            )
        } else {
            return Alert(
                title: Text(alert.title),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}
