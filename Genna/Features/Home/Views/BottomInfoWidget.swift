import SwiftUI

struct BottomInfoWidget: View {
    let event: CalendarEvent?
    let weather: WeatherInfo

    var body: some View {
        GCard {
            HStack(spacing: GSpacing.md) {
                // Calendar event
                if let event {
                    HStack(spacing: GSpacing.sm) {
                        Image(systemName: "calendar")
                            .font(.system(size: 20))
                            .foregroundStyle(GColors.primary)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(event.title)
                                .font(GFonts.callout)
                                .foregroundStyle(GColors.textPrimary)
                            Text(event.location)
                                .font(GFonts.caption)
                                .foregroundStyle(GColors.textSecondary)
                        }
                    }
                }

                Spacer()

                // Weather
                HStack(spacing: GSpacing.xs) {
                    Image(systemName: weather.iconName)
                        .font(.system(size: 20))
                        .foregroundStyle(.yellow)

                    VStack(alignment: .trailing, spacing: 2) {
                        Text("\(weather.temperature)\u{00B0}")
                            .font(GFonts.headline)
                            .foregroundStyle(GColors.textPrimary)
                        Text(weather.condition)
                            .font(GFonts.caption)
                            .foregroundStyle(GColors.textSecondary)
                    }
                }
            }
        }
    }
}
