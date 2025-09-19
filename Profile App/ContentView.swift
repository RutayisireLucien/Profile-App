import SwiftUI

struct ContentView: View {
    var body: some View {
        
        ZStack {
            Color.white.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        HStack(alignment: .top, spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Jerry")
                                    .font(.system(size: 36, weight: .bold))
                                    .foregroundColor(.primary)
                                Text("XXX-XXX-XXXX")
                                    .font(.title3)
                                    .foregroundColor(.gray)
                                HStack(spacing: 6) {
                                    Text("View Dineline")
                                        .font(.headline)
                                        .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                                    Image(systemName: "chevron.right")
                                        .font(.subheadline)
                                        .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                                }
                                .padding(.top, 4)
                                Rectangle()
                                    .fill(Color(.sRGB, white: 0.93, opacity: 1))
                                    .frame(height: 2)
                                    .padding(.top, 16)
                                    .padding(.trailing, 80)
                            }
                            Spacer()
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 110, height: 110)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                                .shadow(radius: 3)
                        }
                        Divider()
                            .padding(.trailing, 80)

                        HStack(spacing: 0) {
                            VStack(spacing: 6) {
                                Image(systemName: "mappin.and.ellipse").font(.title2).foregroundColor(.gray)
                                Text("Address").font(.footnote).foregroundColor(.gray)
                            }.frame(maxWidth: .infinity)
                            Divider().frame(height: 60)
                            VStack(spacing: 6) {
                                Image(systemName: "gearshape").font(.title2).foregroundColor(.gray)
                                Text("Settings").font(.footnote).foregroundColor(.gray)
                            }.frame(maxWidth: .infinity)
                            Divider().frame(height: 60)
                            VStack(spacing: 6) {
                                Image(systemName: "creditcard").font(.title2).foregroundColor(.gray)
                                Text("Payments").font(.footnote).foregroundColor(.gray)
                            }.frame(maxWidth: .infinity)
                        }
                        Divider()
                            .padding(.trailing, 80)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Kooc Order")
                                .font(.title2.weight(.semibold))
                                .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                            VStack(spacing: 8) {
                                HStack(spacing: 12) {
                                    Image(systemName: "pencil").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("New Booking").foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                                Divider()
                                HStack(spacing: 12) {
                                    Image(systemName: "clock.arrow.circlepath").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("Your Ongoing Books").foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                                Divider()
                                HStack(spacing: 12) {
                                    Image(systemName: "book").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("Your Bookings").foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                            }
                            .padding(14)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 2)
                            )
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Kooc Monthly")
                                .font(.title2.weight(.semibold))
                                .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                            VStack(spacing: 8) {
                                HStack(spacing: 12) {
                                    Image(systemName: "calendar").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("Your Week").foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                                Divider()
                                HStack(spacing: 12) {
                                    Image(systemName: "list.bullet.rectangle").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("Plan Next Week").foregroundColor(.primary)
                                    Spacer()
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                                Divider()
                                HStack(spacing: 12) {
                                    Image(systemName: "arrow.clockwise").frame(width: 24).font(.headline).foregroundColor(.gray)
                                    Text("Renew Subscriptions").foregroundColor(.primary)
                                    Spacer()
                                    Text("12 days more")
                                        .font(.footnote.weight(.semibold))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 6)
                                        .background(Capsule().fill(Color.green))
                                        .foregroundColor(.white)
                                    Image(systemName: "chevron.right").font(.subheadline).foregroundColor(.gray)
                                }
                            }
                            .padding(14)
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 2)
                            )
                        }
                        Spacer(minLength: 16)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
                VStack(spacing: 0) {
                    Divider()
                    HStack {
                        VStack(spacing: 4) {
                            Image(systemName: "star")
                            Text("Favourites").font(.caption)
                        }.frame(maxWidth: .infinity)
                        VStack(spacing: 4) {
                            Image(systemName: "tray")
                            Text("Home").font(.caption)
                        }.frame(maxWidth: .infinity)
                        VStack(spacing: 4) {
                            Image(systemName: "bell")
                            Text("Updates").font(.caption)
                        }.frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 10)
                    .foregroundColor(.gray)
                    .background(Color.white)
                }
            }
        }
        .allowsHitTesting(false)
    }
}

#Preview { ContentView() }
